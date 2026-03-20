`timescale 1ns/1ps 
module arbiter(input clk,rstn,
       	       input wr_avail,ra_avail,rd_avail,
       	       input wr,rd,
	       input [2:0] ratio,
	       output reg wr_en,rd_en);

//wire cond,cond1,cond2,cond3,cond4;
wire both_avail,r_avail;

reg [2:0] ratio_r;
wire cmd;
reg [2:0] cmd_cnt;
reg wr_temp,rd_temp;
wire wr_temp1,rd_temp1;

assign both_avail = r_avail && wr_avail;
assign r_avail = ra_avail && rd_avail;

/*
assign cond = (rd || wr || wr_temp1 || rd_temp1);
assign cond1 = ((r_avail && !wr_avail) || (both_avail && ratio_r[2] && (cmd_cnt[1:0] == ratio_r[1:0])));
assign cond2 = ((!r_avail && wr_avail) || (both_avail && !ratio_r[2] && (cmd_cnt[1:0] == ratio[1:0])));
assign cond3 = ((r_avail && !wr_avail) || (!r_avail && !wr_avail) || (both_avail && !ratio_r[2] && (ratio_r[1:0] <= 2'b01)) || (both_avail && !ratio_r[2] && (cmd_cnt[1:0] <= ratio_r[1:0])));
assign cond4 = ((!r_avail && !wr_avail) || (!r_avail && wr_avail) || (both_avail && ratio_r[2] && (ratio_r[1:0] <=2'b01)) || (both_avail && ratio_r[2] && (cmd_cnt[1:0] <= ratio_r[1:0])));
*/

// fsm for states

parameter IDLE=3'b000,RWAIT=3'b001,RSTART=3'b010,WWAIT=3'b011,WSTART=3'b100;

reg [2:0] state,nstate;
/*
always@(posedge clk or negedge rstn)
begin
	if(!rstn)
		state<=IDLE;
	else
		state<=nstate;
end

always@(*)
begin
	nstate=IDLE;
	case(state)
		IDLE:begin
			if((!r_avail && wr_avail) || (both_avail && ratio[2]))
				nstate = WSTART;
			else if((r_avail && !wr_avail) || (both_avail && !ratio[2]))
				nstate = RSTART;
			else if(!r_avail && !wr_avail)
				nstate = IDLE;
			else
				nstate = IDLE;
		      end
		WWAIT:begin
			if(cond)
			begin
				if((!r_avail && wr_avail) || (both_avail && ratio[2]))
					nstate = WSTART;
				else if((both_avail && !ratio[2]))
					nstate = RSTART;
				else if(both_avail && (ratio[1:0]<=2'b01))
					nstate = RWAIT;
				else if(!wr_avail && !r_avail)
					nstate = IDLE;
			end
			else
				nstate = WWAIT;
		      end
		RWAIT:begin
			if(cond)
			begin
				if((r_avail && !wr_avail) || (both_avail && !ratio[2]))
					nstate = RSTART;
				else if((both_avail && ratio[2]))
					nstate = WSTART;
				else if(both_avail && (ratio[1:0]<=2'b01))
					nstate = RWAIT;
				else if(!wr_avail && !r_avail)
					nstate = IDLE;
			end
			else
				nstate = RWAIT;
		       end
		WSTART:begin
			if(cond4)
				nstate = WWAIT;
			else if(cond1)
				nstate = RWAIT;
			else
				nstate = WWAIT;
		       end
		RSTART:begin
			if(cond3)
				nstate = RWAIT;
			else if(cond2)
				nstate = WWAIT;
			else
				nstate = RWAIT;
		       end
		default : nstate = IDLE;
	endcase
end
*/

	
	always @(posedge clk or negedge rstn)
		begin
			if(!rstn)
				state <= IDLE;
			else
				state <= nstate;
		end

	always @(*)
		begin
			case(state)
				IDLE  : if(r_avail && !wr_avail) nstate = RSTART;
				        else if(!r_avail && wr_avail) nstate = WSTART;
		       			else if(both_avail && ratio_r[2]) nstate = WSTART;
		       			else if(both_avail && !ratio_r[2]) nstate = RSTART;
		       			else nstate = IDLE;

	      			RSTART : if(r_avail && !wr_avail)  nstate = RWAIT;
                		       else if(!r_avail && wr_avail)  nstate = WWAIT;
				       else if(both_avail && !ratio_r[2] && (ratio_r[1:0] <=2'b01))  nstate = RWAIT; 
				       else if(both_avail && !ratio_r[2] && ( cmd_cnt[1:0] == ratio_r[1:0] ))   nstate = WWAIT;	               	
				       else if(both_avail && !ratio_r[2] && ( cmd_cnt[1:0] <= ratio_r[1:0] )) nstate = RWAIT;
				       else  nstate = RWAIT;

	       			RWAIT : 
                		       if((rd || wr || wr_temp1 || rd_temp1))
		        		  begin
					      if (r_avail && !wr_avail) nstate = RSTART; 
					      else if(both_avail && ratio_r[1:0] <= 2'b01)  nstate = WWAIT;
					      else if(both_avail && ratio_r[2]) nstate = WSTART;
					      else if(both_avail && !ratio_r[2]) nstate = RSTART; 
		        		      else nstate = IDLE;
					  end
				       else nstate = RWAIT;
		     
			      WSTART : if(r_avail && !wr_avail)  nstate = RWAIT;
                		       else if(!r_avail && wr_avail)  nstate = WWAIT;
                		       else if(both_avail && ratio_r[2] && (ratio_r[1:0] <=2'b01))  nstate = WWAIT; 
                		       else if(both_avail && ratio_r[2] && ( cmd_cnt[1:0] == ratio_r[1:0] ))  nstate = RWAIT;	               		       
				       else if(both_avail && ratio_r[2] && ( cmd_cnt[1:0] <= ratio_r[1:0] )) nstate = WWAIT;
				       else  nstate = WWAIT;

	       			WWAIT : 
                		       if((rd || wr || wr_temp1 || rd_temp1))
		        		  begin
					      if (!r_avail && wr_avail) nstate = WSTART; 
					      else if(both_avail && ratio_r[1:0] <= 2'b01)  nstate = RWAIT;
					      else if(both_avail && ratio_r[2]) nstate = WSTART;
					      else if(both_avail && !ratio_r[2]) nstate = RSTART; 
		        		      else nstate = IDLE;
					  end
				       else nstate = WWAIT;
	
			 default : nstate = IDLE;
		        endcase
		end


assign cmd = ratio_r[2] ? wr : rd;

// ratio_r
always@(posedge clk or negedge rstn)
begin
	if(!rstn)
		ratio_r<= 3'b000;
	else
	begin
		if(state == IDLE)
		       ratio_r<=ratio;
       		else
	 	       ratio_r<=ratio_r;
	end
end

// cmd count
always@(posedge clk or negedge rstn)
begin
	if(!rstn)
		cmd_cnt<= 3'b000;
	else if(state == IDLE)
		cmd_cnt<=3'b001;
	else if(cmd_cnt[1:0] == ratio_r[1:0])
		cmd_cnt<=3'b000;
	else if(cmd)
		cmd_cnt<=cmd_cnt+1'b1;
	else
		cmd_cnt<=cmd_cnt;
end

// read enable 
always@(*)
begin
	if(state == IDLE)
	begin
		if((ratio_r[1:0] <= 2'b01) && !ratio_r[2] && both_avail)
		begin
			rd_en=1'b0;
			rd_temp=1'b1;
		end
		else if((!ratio_r[2] && both_avail) || (!wr_avail && r_avail))
		begin
			rd_en=1'b1;
			rd_temp=1'b0;
		end
		else
		begin
			rd_en=1'b0;
			rd_temp=1'b0;
		end
	end
	else 
	begin
		if((state == RWAIT) && (rd || wr || rd_temp1 || wr_temp1) && (both_avail || (r_avail && !wr_avail)))
		begin
			rd_en=1'b1;
			rd_temp=1'b0;
		end
		else
		begin
			rd_en=1'b0;
			rd_temp=1'b0;
		end
	end
end	
	
// wr_en
always@(*)
begin
	if(state == IDLE)
	begin
		if((ratio_r[1:0] <= 2'b01) && (ratio_r[2] && both_avail))
		begin
			wr_en=1'b0;
			wr_temp=1'b1;
		end
		else if((ratio_r[2] && both_avail) || (wr_avail && !r_avail))
		begin
			wr_en=1'b1;
			wr_temp=1'b0;
		end
		else
		begin
			wr_en=1'b0;
			wr_temp=1'b0;
		end
	end
	else
	begin
		if((state == WWAIT) && (rd || wr || rd_temp1 || wr_temp1) && (both_avail || (!r_avail && wr_avail)))
		begin
			wr_en=1'b1;
			wr_temp=1'b0;
		end
		else
		begin
			wr_en=1'b0;
			wr_temp=1'b0;
		end
	end
end	

sync_2dff #(.DW(1)) rd_temp_dut (.rstn(rstn),
				 .clk(clk),
				 .d(rd_temp),
				 .q(rd_temp1));

sync_2dff #(.DW(1)) wr_temp_dut (.rstn(rstn),
				 .clk(clk),
				 .d(wr_temp),
				 .q(wr_temp1));

endmodule
module sync_2dff #(parameter DW = 1) (
    input              clk,
    input              rstn,
    input  [DW-1:0]    d,
    output reg [DW-1:0] q
);

reg [DW-1:0] q1;

always @(posedge clk or negedge rstn) begin
    if (!rstn) begin
        q1 <= {DW{1'b0}};
        q  <= {DW{1'b0}};
    end else begin
        q1 <= d;
        q  <= q1;
    end
end

endmodule


