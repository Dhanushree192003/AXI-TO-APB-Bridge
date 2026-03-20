/////////////////////////////////////////////////////////////
// Created by: Synopsys DC Ultra(TM) in wire load mode
// Version   : T-2022.03-SP4
// Date      : Fri Mar 20 19:00:22 2026
/////////////////////////////////////////////////////////////


module pulse_sync_2 ( clk, rstn, d, p );
  input clk, rstn, d;
  output p;
  wire   meta1, meta3, meta2, n1;
  tri   clk;
  tri   rstn;

  FD2 meta1_reg ( .D(d), .CP(clk), .CD(rstn), .Q(meta1) );
  FD2 meta2_reg ( .D(meta1), .CP(clk), .CD(rstn), .Q(meta2), .QN(n1) );
  FD2 meta3_reg ( .D(n1), .CP(clk), .CD(rstn), .Q(meta3) );
  AN2P U3 ( .A(meta2), .B(meta3), .Z(p) );
endmodule


module AXI_slave ( Aclk, Aresetn, Awid, Awaddr, Awlen, Awsize, Awburst, Awprot, 
        Awvalid, Awready, Wdata, Wstrb, Wlast, Wvalid, Wready, Bid, Bresp, 
        Bvalid, Bready, Arid, Araddr, Arlen, Arsize, Arburst, Arprot, Arvalid, 
        Arready, Rid, Rdata, rresp, Rready, Rlast, Rvalid, w_addr_ctrl, 
        w_addr_wen, w_addr_full, w_data_ctrl, w_data_wen, w_data_full, 
        r_addr_ctrl, r_addr_wen, r_addr_full, r_data_ctrl, r_data_empty, 
        r_data_ren, wr_resp_2_axi, wr_bid_2_axi, mstr_wr_2_axi, use_mwerr_resp
 );
  input [3:0] Awid;
  input [31:0] Awaddr;
  input [3:0] Awlen;
  input [2:0] Awsize;
  input [1:0] Awburst;
  input [2:0] Awprot;
  input [31:0] Wdata;
  input [3:0] Wstrb;
  output [3:0] Bid;
  output [1:0] Bresp;
  input [3:0] Arid;
  input [31:0] Araddr;
  input [3:0] Arlen;
  input [2:0] Arsize;
  input [1:0] Arburst;
  input [2:0] Arprot;
  output [3:0] Rid;
  output [31:0] Rdata;
  output [1:0] rresp;
  output [47:0] w_addr_ctrl;
  output [36:0] w_data_ctrl;
  output [47:0] r_addr_ctrl;
  input [38:0] r_data_ctrl;
  input [1:0] wr_resp_2_axi;
  input [3:0] wr_bid_2_axi;
  input Aclk, Aresetn, Awvalid, Wlast, Wvalid, Bready, Arvalid, Rready,
         w_addr_full, w_data_full, r_addr_full, r_data_empty, mstr_wr_2_axi,
         use_mwerr_resp;
  output Awready, Wready, Bvalid, Arready, Rlast, Rvalid, w_addr_wen,
         w_data_wen, r_addr_wen, r_data_ren;
  wire   mstr_wr_2_axi_s, w_axi_addr_vld, r_state, r_next_state, n24, n25, n26,
         n27, n3, n4, n5, n6, n7, n8, n9, n10, n11, n12, n13, n14, n15, n16,
         n17, n18, n19, n20, n21, n22, n23, n28, n29, n30;
  wire   [1:0] wr_state;
  tri   Aclk;
  tri   Aresetn;
  tri   [3:0] r_data_ctrl;
  tri   \r_data_ctrl[35] ;
  tri   \r_data_ctrl[34] ;
  tri   \r_data_ctrl[33] ;
  tri   \r_data_ctrl[32] ;
  tri   \r_data_ctrl[31] ;
  tri   \r_data_ctrl[30] ;
  tri   \r_data_ctrl[29] ;
  tri   \r_data_ctrl[28] ;
  tri   \r_data_ctrl[27] ;
  tri   \r_data_ctrl[26] ;
  tri   \r_data_ctrl[25] ;
  tri   \r_data_ctrl[24] ;
  tri   \r_data_ctrl[23] ;
  tri   \r_data_ctrl[22] ;
  tri   \r_data_ctrl[21] ;
  tri   \r_data_ctrl[20] ;
  tri   \r_data_ctrl[19] ;
  tri   \r_data_ctrl[18] ;
  tri   \r_data_ctrl[17] ;
  tri   \r_data_ctrl[16] ;
  tri   \r_data_ctrl[15] ;
  tri   \r_data_ctrl[14] ;
  tri   \r_data_ctrl[13] ;
  tri   \r_data_ctrl[12] ;
  tri   \r_data_ctrl[11] ;
  tri   \r_data_ctrl[10] ;
  tri   \r_data_ctrl[9] ;
  tri   \r_data_ctrl[8] ;
  tri   \r_data_ctrl[7] ;
  tri   \r_data_ctrl[6] ;
  tri   \r_data_ctrl[5] ;
  tri   \r_data_ctrl[4] ;
  tri   \r_data_ctrl[37] ;
  tri   \r_data_ctrl[36] ;
  tri   \Awprot[2] ;
  tri   \Awprot[1] ;
  tri   \Awprot[0] ;
  tri   \Awburst[1] ;
  tri   \Awburst[0] ;
  tri   \Awsize[2] ;
  tri   \Awsize[1] ;
  tri   \Awsize[0] ;
  tri   \Awlen[3] ;
  tri   \Awlen[2] ;
  tri   \Awlen[1] ;
  tri   \Awlen[0] ;
  tri   \Awaddr[31] ;
  tri   \Awaddr[30] ;
  tri   \Awaddr[29] ;
  tri   \Awaddr[28] ;
  tri   \Awaddr[27] ;
  tri   \Awaddr[26] ;
  tri   \Awaddr[25] ;
  tri   \Awaddr[24] ;
  tri   \Awaddr[23] ;
  tri   \Awaddr[22] ;
  tri   \Awaddr[21] ;
  tri   \Awaddr[20] ;
  tri   \Awaddr[19] ;
  tri   \Awaddr[18] ;
  tri   \Awaddr[17] ;
  tri   \Awaddr[16] ;
  tri   \Awaddr[15] ;
  tri   \Awaddr[14] ;
  tri   \Awaddr[13] ;
  tri   \Awaddr[12] ;
  tri   \Awaddr[11] ;
  tri   \Awaddr[10] ;
  tri   \Awaddr[9] ;
  tri   \Awaddr[8] ;
  tri   \Awaddr[7] ;
  tri   \Awaddr[6] ;
  tri   \Awaddr[5] ;
  tri   \Awaddr[4] ;
  tri   \Awaddr[3] ;
  tri   \Awaddr[2] ;
  tri   \Awaddr[1] ;
  tri   \Awaddr[0] ;
  tri   \Awid[3] ;
  tri   \Awid[2] ;
  tri   \Awid[1] ;
  tri   \Awid[0] ;
  tri   w_addr_wen;
  tri   w_addr_full;
  tri   Wlast;
  tri   \Wstrb[3] ;
  tri   \Wstrb[2] ;
  tri   \Wstrb[1] ;
  tri   \Wstrb[0] ;
  tri   \Wdata[31] ;
  tri   \Wdata[30] ;
  tri   \Wdata[29] ;
  tri   \Wdata[28] ;
  tri   \Wdata[27] ;
  tri   \Wdata[26] ;
  tri   \Wdata[25] ;
  tri   \Wdata[24] ;
  tri   \Wdata[23] ;
  tri   \Wdata[22] ;
  tri   \Wdata[21] ;
  tri   \Wdata[20] ;
  tri   \Wdata[19] ;
  tri   \Wdata[18] ;
  tri   \Wdata[17] ;
  tri   \Wdata[16] ;
  tri   \Wdata[15] ;
  tri   \Wdata[14] ;
  tri   \Wdata[13] ;
  tri   \Wdata[12] ;
  tri   \Wdata[11] ;
  tri   \Wdata[10] ;
  tri   \Wdata[9] ;
  tri   \Wdata[8] ;
  tri   \Wdata[7] ;
  tri   \Wdata[6] ;
  tri   \Wdata[5] ;
  tri   \Wdata[4] ;
  tri   \Wdata[3] ;
  tri   \Wdata[2] ;
  tri   \Wdata[1] ;
  tri   \Wdata[0] ;
  tri   w_data_wen;
  tri   w_data_full;
  tri   \Arprot[2] ;
  tri   \Arprot[1] ;
  tri   \Arprot[0] ;
  tri   \Arburst[1] ;
  tri   \Arburst[0] ;
  tri   \Arsize[2] ;
  tri   \Arsize[1] ;
  tri   \Arsize[0] ;
  tri   \Arlen[3] ;
  tri   \Arlen[2] ;
  tri   \Arlen[1] ;
  tri   \Arlen[0] ;
  tri   \Araddr[31] ;
  tri   \Araddr[30] ;
  tri   \Araddr[29] ;
  tri   \Araddr[28] ;
  tri   \Araddr[27] ;
  tri   \Araddr[26] ;
  tri   \Araddr[25] ;
  tri   \Araddr[24] ;
  tri   \Araddr[23] ;
  tri   \Araddr[22] ;
  tri   \Araddr[21] ;
  tri   \Araddr[20] ;
  tri   \Araddr[19] ;
  tri   \Araddr[18] ;
  tri   \Araddr[17] ;
  tri   \Araddr[16] ;
  tri   \Araddr[15] ;
  tri   \Araddr[14] ;
  tri   \Araddr[13] ;
  tri   \Araddr[12] ;
  tri   \Araddr[11] ;
  tri   \Araddr[10] ;
  tri   \Araddr[9] ;
  tri   \Araddr[8] ;
  tri   \Araddr[7] ;
  tri   \Araddr[6] ;
  tri   \Araddr[5] ;
  tri   \Araddr[4] ;
  tri   \Araddr[3] ;
  tri   \Araddr[2] ;
  tri   \Araddr[1] ;
  tri   \Araddr[0] ;
  tri   \Arid[3] ;
  tri   \Arid[2] ;
  tri   \Arid[1] ;
  tri   \Arid[0] ;
  tri   r_addr_wen;
  tri   r_addr_full;
  tri   \r_data_ctrl[38] ;
  tri   r_data_empty;
  tri   r_data_ren;
  assign Rid[3] = r_data_ctrl[3];
  assign Rid[2] = r_data_ctrl[2];
  assign Rid[1] = r_data_ctrl[1];
  assign Rid[0] = r_data_ctrl[0];
  assign Rdata[31] = \r_data_ctrl[35] ;
  assign \r_data_ctrl[35]  = r_data_ctrl[35];
  assign Rdata[30] = \r_data_ctrl[34] ;
  assign \r_data_ctrl[34]  = r_data_ctrl[34];
  assign Rdata[29] = \r_data_ctrl[33] ;
  assign \r_data_ctrl[33]  = r_data_ctrl[33];
  assign Rdata[28] = \r_data_ctrl[32] ;
  assign \r_data_ctrl[32]  = r_data_ctrl[32];
  assign Rdata[27] = \r_data_ctrl[31] ;
  assign \r_data_ctrl[31]  = r_data_ctrl[31];
  assign Rdata[26] = \r_data_ctrl[30] ;
  assign \r_data_ctrl[30]  = r_data_ctrl[30];
  assign Rdata[25] = \r_data_ctrl[29] ;
  assign \r_data_ctrl[29]  = r_data_ctrl[29];
  assign Rdata[24] = \r_data_ctrl[28] ;
  assign \r_data_ctrl[28]  = r_data_ctrl[28];
  assign Rdata[23] = \r_data_ctrl[27] ;
  assign \r_data_ctrl[27]  = r_data_ctrl[27];
  assign Rdata[22] = \r_data_ctrl[26] ;
  assign \r_data_ctrl[26]  = r_data_ctrl[26];
  assign Rdata[21] = \r_data_ctrl[25] ;
  assign \r_data_ctrl[25]  = r_data_ctrl[25];
  assign Rdata[20] = \r_data_ctrl[24] ;
  assign \r_data_ctrl[24]  = r_data_ctrl[24];
  assign Rdata[19] = \r_data_ctrl[23] ;
  assign \r_data_ctrl[23]  = r_data_ctrl[23];
  assign Rdata[18] = \r_data_ctrl[22] ;
  assign \r_data_ctrl[22]  = r_data_ctrl[22];
  assign Rdata[17] = \r_data_ctrl[21] ;
  assign \r_data_ctrl[21]  = r_data_ctrl[21];
  assign Rdata[16] = \r_data_ctrl[20] ;
  assign \r_data_ctrl[20]  = r_data_ctrl[20];
  assign Rdata[15] = \r_data_ctrl[19] ;
  assign \r_data_ctrl[19]  = r_data_ctrl[19];
  assign Rdata[14] = \r_data_ctrl[18] ;
  assign \r_data_ctrl[18]  = r_data_ctrl[18];
  assign Rdata[13] = \r_data_ctrl[17] ;
  assign \r_data_ctrl[17]  = r_data_ctrl[17];
  assign Rdata[12] = \r_data_ctrl[16] ;
  assign \r_data_ctrl[16]  = r_data_ctrl[16];
  assign Rdata[11] = \r_data_ctrl[15] ;
  assign \r_data_ctrl[15]  = r_data_ctrl[15];
  assign Rdata[10] = \r_data_ctrl[14] ;
  assign \r_data_ctrl[14]  = r_data_ctrl[14];
  assign Rdata[9] = \r_data_ctrl[13] ;
  assign \r_data_ctrl[13]  = r_data_ctrl[13];
  assign Rdata[8] = \r_data_ctrl[12] ;
  assign \r_data_ctrl[12]  = r_data_ctrl[12];
  assign Rdata[7] = \r_data_ctrl[11] ;
  assign \r_data_ctrl[11]  = r_data_ctrl[11];
  assign Rdata[6] = \r_data_ctrl[10] ;
  assign \r_data_ctrl[10]  = r_data_ctrl[10];
  assign Rdata[5] = \r_data_ctrl[9] ;
  assign \r_data_ctrl[9]  = r_data_ctrl[9];
  assign Rdata[4] = \r_data_ctrl[8] ;
  assign \r_data_ctrl[8]  = r_data_ctrl[8];
  assign Rdata[3] = \r_data_ctrl[7] ;
  assign \r_data_ctrl[7]  = r_data_ctrl[7];
  assign Rdata[2] = \r_data_ctrl[6] ;
  assign \r_data_ctrl[6]  = r_data_ctrl[6];
  assign Rdata[1] = \r_data_ctrl[5] ;
  assign \r_data_ctrl[5]  = r_data_ctrl[5];
  assign Rdata[0] = \r_data_ctrl[4] ;
  assign \r_data_ctrl[4]  = r_data_ctrl[4];
  assign rresp[1] = \r_data_ctrl[37] ;
  assign \r_data_ctrl[37]  = r_data_ctrl[37];
  assign rresp[0] = \r_data_ctrl[36] ;
  assign \r_data_ctrl[36]  = r_data_ctrl[36];
  assign w_addr_ctrl[47] = \Awprot[2] ;
  assign \Awprot[2]  = Awprot[2];
  assign w_addr_ctrl[46] = \Awprot[1] ;
  assign \Awprot[1]  = Awprot[1];
  assign w_addr_ctrl[45] = \Awprot[0] ;
  assign \Awprot[0]  = Awprot[0];
  assign w_addr_ctrl[44] = \Awburst[1] ;
  assign \Awburst[1]  = Awburst[1];
  assign w_addr_ctrl[43] = \Awburst[0] ;
  assign \Awburst[0]  = Awburst[0];
  assign w_addr_ctrl[42] = \Awsize[2] ;
  assign \Awsize[2]  = Awsize[2];
  assign w_addr_ctrl[41] = \Awsize[1] ;
  assign \Awsize[1]  = Awsize[1];
  assign w_addr_ctrl[40] = \Awsize[0] ;
  assign \Awsize[0]  = Awsize[0];
  assign w_addr_ctrl[39] = \Awlen[3] ;
  assign \Awlen[3]  = Awlen[3];
  assign w_addr_ctrl[38] = \Awlen[2] ;
  assign \Awlen[2]  = Awlen[2];
  assign w_addr_ctrl[37] = \Awlen[1] ;
  assign \Awlen[1]  = Awlen[1];
  assign w_addr_ctrl[36] = \Awlen[0] ;
  assign \Awlen[0]  = Awlen[0];
  assign w_addr_ctrl[35] = \Awaddr[31] ;
  assign \Awaddr[31]  = Awaddr[31];
  assign w_addr_ctrl[34] = \Awaddr[30] ;
  assign \Awaddr[30]  = Awaddr[30];
  assign w_addr_ctrl[33] = \Awaddr[29] ;
  assign \Awaddr[29]  = Awaddr[29];
  assign w_addr_ctrl[32] = \Awaddr[28] ;
  assign \Awaddr[28]  = Awaddr[28];
  assign w_addr_ctrl[31] = \Awaddr[27] ;
  assign \Awaddr[27]  = Awaddr[27];
  assign w_addr_ctrl[30] = \Awaddr[26] ;
  assign \Awaddr[26]  = Awaddr[26];
  assign w_addr_ctrl[29] = \Awaddr[25] ;
  assign \Awaddr[25]  = Awaddr[25];
  assign w_addr_ctrl[28] = \Awaddr[24] ;
  assign \Awaddr[24]  = Awaddr[24];
  assign w_addr_ctrl[27] = \Awaddr[23] ;
  assign \Awaddr[23]  = Awaddr[23];
  assign w_addr_ctrl[26] = \Awaddr[22] ;
  assign \Awaddr[22]  = Awaddr[22];
  assign w_addr_ctrl[25] = \Awaddr[21] ;
  assign \Awaddr[21]  = Awaddr[21];
  assign w_addr_ctrl[24] = \Awaddr[20] ;
  assign \Awaddr[20]  = Awaddr[20];
  assign w_addr_ctrl[23] = \Awaddr[19] ;
  assign \Awaddr[19]  = Awaddr[19];
  assign w_addr_ctrl[22] = \Awaddr[18] ;
  assign \Awaddr[18]  = Awaddr[18];
  assign w_addr_ctrl[21] = \Awaddr[17] ;
  assign \Awaddr[17]  = Awaddr[17];
  assign w_addr_ctrl[20] = \Awaddr[16] ;
  assign \Awaddr[16]  = Awaddr[16];
  assign w_addr_ctrl[19] = \Awaddr[15] ;
  assign \Awaddr[15]  = Awaddr[15];
  assign w_addr_ctrl[18] = \Awaddr[14] ;
  assign \Awaddr[14]  = Awaddr[14];
  assign w_addr_ctrl[17] = \Awaddr[13] ;
  assign \Awaddr[13]  = Awaddr[13];
  assign w_addr_ctrl[16] = \Awaddr[12] ;
  assign \Awaddr[12]  = Awaddr[12];
  assign w_addr_ctrl[15] = \Awaddr[11] ;
  assign \Awaddr[11]  = Awaddr[11];
  assign w_addr_ctrl[14] = \Awaddr[10] ;
  assign \Awaddr[10]  = Awaddr[10];
  assign w_addr_ctrl[13] = \Awaddr[9] ;
  assign \Awaddr[9]  = Awaddr[9];
  assign w_addr_ctrl[12] = \Awaddr[8] ;
  assign \Awaddr[8]  = Awaddr[8];
  assign w_addr_ctrl[11] = \Awaddr[7] ;
  assign \Awaddr[7]  = Awaddr[7];
  assign w_addr_ctrl[10] = \Awaddr[6] ;
  assign \Awaddr[6]  = Awaddr[6];
  assign w_addr_ctrl[9] = \Awaddr[5] ;
  assign \Awaddr[5]  = Awaddr[5];
  assign w_addr_ctrl[8] = \Awaddr[4] ;
  assign \Awaddr[4]  = Awaddr[4];
  assign w_addr_ctrl[7] = \Awaddr[3] ;
  assign \Awaddr[3]  = Awaddr[3];
  assign w_addr_ctrl[6] = \Awaddr[2] ;
  assign \Awaddr[2]  = Awaddr[2];
  assign w_addr_ctrl[5] = \Awaddr[1] ;
  assign \Awaddr[1]  = Awaddr[1];
  assign w_addr_ctrl[4] = \Awaddr[0] ;
  assign \Awaddr[0]  = Awaddr[0];
  assign w_addr_ctrl[3] = \Awid[3] ;
  assign \Awid[3]  = Awid[3];
  assign w_addr_ctrl[2] = \Awid[2] ;
  assign \Awid[2]  = Awid[2];
  assign w_addr_ctrl[1] = \Awid[1] ;
  assign \Awid[1]  = Awid[1];
  assign w_addr_ctrl[0] = \Awid[0] ;
  assign \Awid[0]  = Awid[0];
  assign w_data_ctrl[36] = Wlast;
  assign w_data_ctrl[35] = \Wstrb[3] ;
  assign \Wstrb[3]  = Wstrb[3];
  assign w_data_ctrl[34] = \Wstrb[2] ;
  assign \Wstrb[2]  = Wstrb[2];
  assign w_data_ctrl[33] = \Wstrb[1] ;
  assign \Wstrb[1]  = Wstrb[1];
  assign w_data_ctrl[32] = \Wstrb[0] ;
  assign \Wstrb[0]  = Wstrb[0];
  assign w_data_ctrl[31] = \Wdata[31] ;
  assign \Wdata[31]  = Wdata[31];
  assign w_data_ctrl[30] = \Wdata[30] ;
  assign \Wdata[30]  = Wdata[30];
  assign w_data_ctrl[29] = \Wdata[29] ;
  assign \Wdata[29]  = Wdata[29];
  assign w_data_ctrl[28] = \Wdata[28] ;
  assign \Wdata[28]  = Wdata[28];
  assign w_data_ctrl[27] = \Wdata[27] ;
  assign \Wdata[27]  = Wdata[27];
  assign w_data_ctrl[26] = \Wdata[26] ;
  assign \Wdata[26]  = Wdata[26];
  assign w_data_ctrl[25] = \Wdata[25] ;
  assign \Wdata[25]  = Wdata[25];
  assign w_data_ctrl[24] = \Wdata[24] ;
  assign \Wdata[24]  = Wdata[24];
  assign w_data_ctrl[23] = \Wdata[23] ;
  assign \Wdata[23]  = Wdata[23];
  assign w_data_ctrl[22] = \Wdata[22] ;
  assign \Wdata[22]  = Wdata[22];
  assign w_data_ctrl[21] = \Wdata[21] ;
  assign \Wdata[21]  = Wdata[21];
  assign w_data_ctrl[20] = \Wdata[20] ;
  assign \Wdata[20]  = Wdata[20];
  assign w_data_ctrl[19] = \Wdata[19] ;
  assign \Wdata[19]  = Wdata[19];
  assign w_data_ctrl[18] = \Wdata[18] ;
  assign \Wdata[18]  = Wdata[18];
  assign w_data_ctrl[17] = \Wdata[17] ;
  assign \Wdata[17]  = Wdata[17];
  assign w_data_ctrl[16] = \Wdata[16] ;
  assign \Wdata[16]  = Wdata[16];
  assign w_data_ctrl[15] = \Wdata[15] ;
  assign \Wdata[15]  = Wdata[15];
  assign w_data_ctrl[14] = \Wdata[14] ;
  assign \Wdata[14]  = Wdata[14];
  assign w_data_ctrl[13] = \Wdata[13] ;
  assign \Wdata[13]  = Wdata[13];
  assign w_data_ctrl[12] = \Wdata[12] ;
  assign \Wdata[12]  = Wdata[12];
  assign w_data_ctrl[11] = \Wdata[11] ;
  assign \Wdata[11]  = Wdata[11];
  assign w_data_ctrl[10] = \Wdata[10] ;
  assign \Wdata[10]  = Wdata[10];
  assign w_data_ctrl[9] = \Wdata[9] ;
  assign \Wdata[9]  = Wdata[9];
  assign w_data_ctrl[8] = \Wdata[8] ;
  assign \Wdata[8]  = Wdata[8];
  assign w_data_ctrl[7] = \Wdata[7] ;
  assign \Wdata[7]  = Wdata[7];
  assign w_data_ctrl[6] = \Wdata[6] ;
  assign \Wdata[6]  = Wdata[6];
  assign w_data_ctrl[5] = \Wdata[5] ;
  assign \Wdata[5]  = Wdata[5];
  assign w_data_ctrl[4] = \Wdata[4] ;
  assign \Wdata[4]  = Wdata[4];
  assign w_data_ctrl[3] = \Wdata[3] ;
  assign \Wdata[3]  = Wdata[3];
  assign w_data_ctrl[2] = \Wdata[2] ;
  assign \Wdata[2]  = Wdata[2];
  assign w_data_ctrl[1] = \Wdata[1] ;
  assign \Wdata[1]  = Wdata[1];
  assign w_data_ctrl[0] = \Wdata[0] ;
  assign \Wdata[0]  = Wdata[0];
  assign r_addr_ctrl[47] = \Arprot[2] ;
  assign \Arprot[2]  = Arprot[2];
  assign r_addr_ctrl[46] = \Arprot[1] ;
  assign \Arprot[1]  = Arprot[1];
  assign r_addr_ctrl[45] = \Arprot[0] ;
  assign \Arprot[0]  = Arprot[0];
  assign r_addr_ctrl[44] = \Arburst[1] ;
  assign \Arburst[1]  = Arburst[1];
  assign r_addr_ctrl[43] = \Arburst[0] ;
  assign \Arburst[0]  = Arburst[0];
  assign r_addr_ctrl[42] = \Arsize[2] ;
  assign \Arsize[2]  = Arsize[2];
  assign r_addr_ctrl[41] = \Arsize[1] ;
  assign \Arsize[1]  = Arsize[1];
  assign r_addr_ctrl[40] = \Arsize[0] ;
  assign \Arsize[0]  = Arsize[0];
  assign r_addr_ctrl[39] = \Arlen[3] ;
  assign \Arlen[3]  = Arlen[3];
  assign r_addr_ctrl[38] = \Arlen[2] ;
  assign \Arlen[2]  = Arlen[2];
  assign r_addr_ctrl[37] = \Arlen[1] ;
  assign \Arlen[1]  = Arlen[1];
  assign r_addr_ctrl[36] = \Arlen[0] ;
  assign \Arlen[0]  = Arlen[0];
  assign r_addr_ctrl[35] = \Araddr[31] ;
  assign \Araddr[31]  = Araddr[31];
  assign r_addr_ctrl[34] = \Araddr[30] ;
  assign \Araddr[30]  = Araddr[30];
  assign r_addr_ctrl[33] = \Araddr[29] ;
  assign \Araddr[29]  = Araddr[29];
  assign r_addr_ctrl[32] = \Araddr[28] ;
  assign \Araddr[28]  = Araddr[28];
  assign r_addr_ctrl[31] = \Araddr[27] ;
  assign \Araddr[27]  = Araddr[27];
  assign r_addr_ctrl[30] = \Araddr[26] ;
  assign \Araddr[26]  = Araddr[26];
  assign r_addr_ctrl[29] = \Araddr[25] ;
  assign \Araddr[25]  = Araddr[25];
  assign r_addr_ctrl[28] = \Araddr[24] ;
  assign \Araddr[24]  = Araddr[24];
  assign r_addr_ctrl[27] = \Araddr[23] ;
  assign \Araddr[23]  = Araddr[23];
  assign r_addr_ctrl[26] = \Araddr[22] ;
  assign \Araddr[22]  = Araddr[22];
  assign r_addr_ctrl[25] = \Araddr[21] ;
  assign \Araddr[21]  = Araddr[21];
  assign r_addr_ctrl[24] = \Araddr[20] ;
  assign \Araddr[20]  = Araddr[20];
  assign r_addr_ctrl[23] = \Araddr[19] ;
  assign \Araddr[19]  = Araddr[19];
  assign r_addr_ctrl[22] = \Araddr[18] ;
  assign \Araddr[18]  = Araddr[18];
  assign r_addr_ctrl[21] = \Araddr[17] ;
  assign \Araddr[17]  = Araddr[17];
  assign r_addr_ctrl[20] = \Araddr[16] ;
  assign \Araddr[16]  = Araddr[16];
  assign r_addr_ctrl[19] = \Araddr[15] ;
  assign \Araddr[15]  = Araddr[15];
  assign r_addr_ctrl[18] = \Araddr[14] ;
  assign \Araddr[14]  = Araddr[14];
  assign r_addr_ctrl[17] = \Araddr[13] ;
  assign \Araddr[13]  = Araddr[13];
  assign r_addr_ctrl[16] = \Araddr[12] ;
  assign \Araddr[12]  = Araddr[12];
  assign r_addr_ctrl[15] = \Araddr[11] ;
  assign \Araddr[11]  = Araddr[11];
  assign r_addr_ctrl[14] = \Araddr[10] ;
  assign \Araddr[10]  = Araddr[10];
  assign r_addr_ctrl[13] = \Araddr[9] ;
  assign \Araddr[9]  = Araddr[9];
  assign r_addr_ctrl[12] = \Araddr[8] ;
  assign \Araddr[8]  = Araddr[8];
  assign r_addr_ctrl[11] = \Araddr[7] ;
  assign \Araddr[7]  = Araddr[7];
  assign r_addr_ctrl[10] = \Araddr[6] ;
  assign \Araddr[6]  = Araddr[6];
  assign r_addr_ctrl[9] = \Araddr[5] ;
  assign \Araddr[5]  = Araddr[5];
  assign r_addr_ctrl[8] = \Araddr[4] ;
  assign \Araddr[4]  = Araddr[4];
  assign r_addr_ctrl[7] = \Araddr[3] ;
  assign \Araddr[3]  = Araddr[3];
  assign r_addr_ctrl[6] = \Araddr[2] ;
  assign \Araddr[2]  = Araddr[2];
  assign r_addr_ctrl[5] = \Araddr[1] ;
  assign \Araddr[1]  = Araddr[1];
  assign r_addr_ctrl[4] = \Araddr[0] ;
  assign \Araddr[0]  = Araddr[0];
  assign r_addr_ctrl[3] = \Arid[3] ;
  assign \Arid[3]  = Arid[3];
  assign r_addr_ctrl[2] = \Arid[2] ;
  assign \Arid[2]  = Arid[2];
  assign r_addr_ctrl[1] = \Arid[1] ;
  assign \Arid[1]  = Arid[1];
  assign r_addr_ctrl[0] = \Arid[0] ;
  assign \Arid[0]  = Arid[0];
  assign Rvalid = r_state;

  pulse_sync_2 pulse_sync_u_mstr_wr_2_axi ( .clk(Aclk), .rstn(Aresetn), .d(
        mstr_wr_2_axi), .p(mstr_wr_2_axi_s) );
  FD2 r_state_reg ( .D(r_next_state), .CP(Aclk), .CD(Aresetn), .Q(r_state), 
        .QN(n30) );
  FD2 w_axi_addr_vld_reg ( .D(w_addr_wen), .CP(Aclk), .CD(Aresetn), .Q(
        w_axi_addr_vld) );
  FD2 \wr_state_reg[0]  ( .D(n27), .CP(Aclk), .CD(Aresetn), .Q(wr_state[0]), 
        .QN(n29) );
  FD2 \wr_state_reg[1]  ( .D(n26), .CP(Aclk), .CD(Aresetn), .Q(wr_state[1]), 
        .QN(n28) );
  FD2 \Bresp_reg[1]  ( .D(n25), .CP(Aclk), .CD(Aresetn), .Q(Bresp[1]) );
  FD2 \Bresp_reg[0]  ( .D(n24), .CP(Aclk), .CD(Aresetn), .Q(Bresp[0]) );
  IVP U3 ( .A(w_data_full), .Z(Wready) );
  ND2 U4 ( .A(wr_state[0]), .B(n28), .Z(n17) );
  IVP U5 ( .A(n17), .Z(n8) );
  NR2 U6 ( .A(n28), .B(n29), .Z(n21) );
  AO2 U7 ( .A(n8), .B(\Awid[3] ), .C(n21), .D(wr_bid_2_axi[3]), .Z(n3) );
  IVP U8 ( .A(n3), .Z(Bid[3]) );
  IVP U9 ( .A(w_addr_full), .Z(Awready) );
  IVP U10 ( .A(r_addr_full), .Z(Arready) );
  AN2P U11 ( .A(Wvalid), .B(Wready), .Z(w_data_wen) );
  AN2P U12 ( .A(Arvalid), .B(Arready), .Z(r_addr_wen) );
  AN2P U13 ( .A(Awvalid), .B(Awready), .Z(w_addr_wen) );
  NR2 U14 ( .A(r_state), .B(r_data_empty), .Z(r_data_ren) );
  AN2P U15 ( .A(r_state), .B(r_data_ctrl[38]), .Z(Rlast) );
  AO2 U16 ( .A(r_state), .B(Rready), .C(r_data_empty), .D(n30), .Z(
        r_next_state) );
  ND2 U17 ( .A(wr_bid_2_axi[2]), .B(n21), .Z(n5) );
  ND2 U18 ( .A(\Awid[2] ), .B(n8), .Z(n4) );
  ND2 U19 ( .A(n5), .B(n4), .Z(Bid[2]) );
  ND2 U20 ( .A(wr_bid_2_axi[1]), .B(n21), .Z(n7) );
  ND2 U21 ( .A(\Awid[1] ), .B(n8), .Z(n6) );
  ND2 U22 ( .A(n7), .B(n6), .Z(Bid[1]) );
  ND2 U23 ( .A(wr_bid_2_axi[0]), .B(n21), .Z(n10) );
  ND2 U24 ( .A(\Awid[0] ), .B(n8), .Z(n9) );
  ND2 U25 ( .A(n10), .B(n9), .Z(Bid[0]) );
  NR2 U26 ( .A(wr_state[0]), .B(use_mwerr_resp), .Z(n11) );
  ND2 U27 ( .A(w_axi_addr_vld), .B(n11), .Z(n13) );
  ND4 U28 ( .A(wr_state[0]), .B(use_mwerr_resp), .C(mstr_wr_2_axi_s), .D(
        Bready), .Z(n12) );
  ND2 U29 ( .A(wr_state[1]), .B(n12), .Z(n15) );
  AO3 U30 ( .A(Bready), .B(n17), .C(n13), .D(n15), .Z(n27) );
  ND2 U31 ( .A(use_mwerr_resp), .B(n29), .Z(n14) );
  ND2 U32 ( .A(n15), .B(n14), .Z(n26) );
  ND2 U33 ( .A(use_mwerr_resp), .B(mstr_wr_2_axi_s), .Z(n16) );
  AO4 U34 ( .A(use_mwerr_resp), .B(n17), .C(n28), .D(n16), .Z(Bvalid) );
  IVP U35 ( .A(n21), .Z(n20) );
  ND2 U36 ( .A(Bresp[1]), .B(n20), .Z(n19) );
  ND2 U37 ( .A(n21), .B(wr_resp_2_axi[1]), .Z(n18) );
  ND2 U38 ( .A(n19), .B(n18), .Z(n25) );
  ND2 U39 ( .A(Bresp[0]), .B(n20), .Z(n23) );
  ND2 U40 ( .A(n21), .B(wr_resp_2_axi[0]), .Z(n22) );
  ND2 U41 ( .A(n23), .B(n22), .Z(n24) );
endmodule


module fifo_sb ( sclk, s_rstn, wa_push, wa_wdata, wa_full, wd_push, wd_wdata, 
        wd_full, ra_push, ra_wdata, ra_full, rd_pop, rd_rdata, rd_empty, mclk, 
        m_rstn, wa_pop, wa_rdata, wa_empty, wd_pop, wd_rdata, wd_empty, ra_pop, 
        ra_rdata, ra_empty, rd_push, rd_wdata, rd_full );
  input [47:0] wa_wdata;
  input [36:0] wd_wdata;
  input [47:0] ra_wdata;
  output [38:0] rd_rdata;
  output [47:0] wa_rdata;
  output [36:0] wd_rdata;
  output [47:0] ra_rdata;
  input [38:0] rd_wdata;
  input sclk, s_rstn, wa_push, wd_push, ra_push, rd_pop, mclk, m_rstn, wa_pop,
         wd_pop, ra_pop, rd_push;
  output wa_full, wd_full, ra_full, rd_empty, wa_empty, wd_empty, ra_empty,
         rd_full;

  tri   sclk;
  tri   s_rstn;
  tri   wa_push;
  tri   [47:0] wa_wdata;
  tri   wa_full;
  tri   wd_push;
  tri   [36:0] wd_wdata;
  tri   wd_full;
  tri   ra_push;
  tri   [47:0] ra_wdata;
  tri   ra_full;
  tri   rd_pop;
  tri   [38:0] rd_rdata;
  tri   rd_empty;
  tri   mclk;
  tri   m_rstn;
  tri   wa_pop;
  tri   [47:0] wa_rdata;
  tri   wa_empty;
  tri   wd_pop;
  tri   [36:0] wd_rdata;
  tri   wd_empty;
  tri   ra_pop;
  tri   [47:0] ra_rdata;
  tri   ra_empty;
  tri   rd_push;
  tri   [38:0] rd_wdata;
  tri   rd_full;

  dp_fifo wa_fifo ( .wclk(sclk), .wrstn(s_rstn), .push(wa_push), .wdata(
        wa_wdata), .full(wa_full), .rclk(mclk), .rrstn(m_rstn), .pop(wa_pop), 
        .rdata(wa_rdata), .empty(wa_empty) );
  dp_fifo wd_fifo ( .wclk(sclk), .wrstn(s_rstn), .push(wd_push), .wdata(
        wd_wdata), .full(wd_full), .rclk(mclk), .rrstn(m_rstn), .pop(wd_pop), 
        .rdata(wd_rdata), .empty(wd_empty) );
  dp_fifo ra_fifo ( .wclk(sclk), .wrstn(s_rstn), .push(ra_push), .wdata(
        ra_wdata), .full(ra_full), .rclk(mclk), .rrstn(m_rstn), .pop(ra_pop), 
        .rdata(ra_rdata), .empty(ra_empty) );
  dp_fifo rd_fifo ( .wclk(mclk), .wrstn(m_rstn), .push(rd_push), .wdata(
        rd_wdata), .full(rd_full), .rclk(sclk), .rrstn(s_rstn), .pop(rd_pop), 
        .rdata(rd_rdata), .empty(rd_empty) );
endmodule


module pulse_sync_0 ( clk, rstn, d, p );
  input clk, rstn, d;
  output p;
  wire   meta1, meta3, meta2, n1;
  tri   clk;
  tri   rstn;
  tri   p;

  FD2 meta1_reg ( .D(d), .CP(clk), .CD(rstn), .Q(meta1) );
  FD2 meta2_reg ( .D(meta1), .CP(clk), .CD(rstn), .Q(meta2), .QN(n1) );
  FD2 meta3_reg ( .D(n1), .CP(clk), .CD(rstn), .Q(meta3) );
  AN2P U3 ( .A(meta2), .B(meta3), .Z(p) );
endmodule


module pulse_sync_1 ( clk, rstn, d, p );
  input clk, rstn, d;
  output p;
  wire   meta1, meta3, meta2, n1;
  tri   clk;
  tri   rstn;
  tri   p;

  FD2 meta1_reg ( .D(d), .CP(clk), .CD(rstn), .Q(meta1) );
  FD2 meta2_reg ( .D(meta1), .CP(clk), .CD(rstn), .Q(meta2), .QN(n1) );
  FD2 meta3_reg ( .D(n1), .CP(clk), .CD(rstn), .Q(meta3) );
  AN2P U3 ( .A(meta2), .B(meta3), .Z(p) );
endmodule


module addr_cal ( pclk, presetn, waddr_ren, raddr_ren, waddr_ctrl_rdata, 
        raddr_ctrl_rdata, waddr_fifo_empty, raddr_fifo_empty, waddr_fifo_pop, 
        raddr_fifo_pop, r_write_prot_addr_id, r_read_prot_addr_id, w_addr_fe, 
        r_addr_fe );
  input [47:0] waddr_ctrl_rdata;
  input [47:0] raddr_ctrl_rdata;
  output [42:0] r_write_prot_addr_id;
  output [42:0] r_read_prot_addr_id;
  input pclk, presetn, waddr_ren, raddr_ren, waddr_fifo_empty,
         raddr_fifo_empty;
  output waddr_fifo_pop, raddr_fifo_pop, w_addr_fe, r_addr_fe;
  wire   w_pop, waddr_calc_progress, N38, N39, N40, N41, N42, N43, N44, N45,
         N46, N47, N48, N49, N50, N51, N52, N53, N54, N55, N56, N57, N58, N59,
         N60, N61, N62, N63, N64, N65, N66, N67, N68, N69, N84, N85, N86, N87,
         N88, N89, N90, N91, N93, N94, r_pop, N95, raddr_calc_progress, N123,
         N124, N125, N126, N127, N128, N129, N130, N131, N132, N133, N134,
         N135, N136, N137, N138, N139, N140, N141, N142, N143, N144, N145,
         N146, N147, N148, N149, N150, N151, N152, N153, N154, N169, N170,
         N171, N172, N173, N174, N175, N176, N178, N179, n1, n2, n3, n4, n5,
         n6, n7, n8, n9, n10, n11, n12, n13, n14, n15, n16, n17, n18, n19, n20,
         n21, n22, n23, n24, n25, n26, n27, n28, n29, n30, n31, n33, n34, n35,
         n36, n37, n38, n39, n40, n41, n42, n43, n44, n45, n46, n47, n48, n49,
         n50, n51, n52, n53, n54, n55, n56, n57, n58, n59, n60, n61, n62, n63,
         n64, n66, n67, n68, n69, n70, n71, n72, n73, n74, n75, n76, n77, n78,
         n79, n80, n81, n82, n83, n84, n85, n86, n87, n88, n89, n90, n91, n92,
         n93, n94, n95, n96, n97, n98, n99, n100, n101, n102, n103, n104, n105,
         n106, n107, n108, n109, n110, n111, n112, n113, n114, n115, n116,
         n117, n118, n119, n120, n121, n122, n123, n124, n125, n126, n127,
         n128, n129, n130, n145, n146, n147, n148, n149, n150, n151, n153,
         n163, n166, n167, n168, n169, n170, n171, n172, n174, n184, n32, n65,
         n131, n132, n133, n134, n135, n136, n137, n138, n139, n140, n141,
         n142, n143, n144, n152, n154, n155, n156, n157, n158, n159, n160,
         n161, n162, n164, n165, n173, n175, n176, n177, n178, n179, n180,
         n181, n182, n183, n185, n186, n187, n188, n189, n190, n191, n192,
         n193, n194, n195, n196, n197, n198, n199, n200, n201, n202, n203,
         n204, n205, n206, n207, n208, n209, n210, n211, n212, n213, n214,
         n215, n216, n217, n218, n219, n220, n221, n222, n223, n224, n225,
         n226, n227, n228, n229, n230, n231, n232, n233, n234, n235, n236,
         n237, n238, n239, n240, n241, n242, n243, n244, n245, n246, n247,
         n248, n249, n250, n251, n252, n253, n254, n255, n256, n257, n258,
         n259, n260, n261, n262, n263, n264, n265, n266, n267, n268, n269,
         n270, n271, n272, n273, n274, n275, n276, n277, n278, n279, n280,
         n281, n282, n283, n284, n285, n286, n287, n288, n289, n290, n291,
         n292, n293, n294, n295, n296, n297, n298, n299, n300, n301, n302,
         n303, n304, n305, n306, n307, n308, n309, n310, n311, n312, n313,
         n314, n315, n316, n317, n318, n319, n320, n321, n322, n323, n324,
         n325, n326, n327, n328, n329, n330, n331, n332, n333, n334, n335,
         n336, n337, n338, n339, n340, n341, n342, n343, n344, n345, n346,
         n347, n348, n349, n350, n351, n352, n353, n354, n355, n356, n357,
         n358, n359, n360, n361, n362, n363, n364, n365, n366, n367, n368,
         n369, n370, n371, n372, n373, n374, n375, n376, n377, n378, n379,
         n380, n381, n382, n383, n384, n385, n386, n387, n388, n389, n390,
         n391, n392, n393, n394, n395, n396, n397, n398, n399, n400, n401,
         n402, n403, n404, n405, n406, n407, n408, n409, n410, n411, n412,
         n413, n414, n415, n416, n417, n418, n419, n420, n421, n422, n423,
         n424, n425, n426, n427, n428, n429, n430, n431, n432, n433, n434,
         n435, n436, n437, n438, n439, n440, n441, n442, n443, n444, n445,
         n446, n447, n448, n449, n450, n451, n452, n453, n454, n455, n456,
         n457, n458, n459, n460, n461, n462, n463, n464, n465, n466, n467,
         n468, n469, n470, n471, n472, n473, n474, n475, n476, n477, n478,
         n479, n480, n481, n482, n483, n484, n485, n486, n487, n488, n489,
         n490, n491, n492, n493, n494, n495, n496, n497, n498, n499, n500,
         n501, n502, n503, n504, n505, n506, n507, n508, n509, n510, n511,
         n512, n513, n514, n515, n516, n517, n518, n519, n520, n521, n522,
         n523, n524, n525, n526, n527, n528, n529, n530, n531, n532, n533,
         n534, n535, n536, n537, n538, n539, n540, n541, n542, n543, n544,
         n545, n546, n547, n548, n549, n550, n551, n552, n553, n554;
  wire   [4:0] w_count;
  wire   [4:0] r_count;
  tri   pclk;
  tri   presetn;
  tri   waddr_ren;
  tri   raddr_ren;
  tri   [47:0] waddr_ctrl_rdata;
  tri   [47:0] raddr_ctrl_rdata;
  tri   waddr_fifo_empty;
  tri   raddr_fifo_empty;
  tri   waddr_fifo_pop;
  tri   raddr_fifo_pop;
  tri   [42:0] r_write_prot_addr_id;
  tri   [42:0] r_read_prot_addr_id;
  tri   w_addr_fe;
  tri   r_addr_fe;
  tri   w_addr_push;
  tri   [35:4] w_write_prot_addr_id;
  tri   w_addr_ff;
  tri   r_addr_push;
  tri   [35:4] w_read_prot_addr_id;
  tri   r_addr_ff;

  sync_fifo sync_fifo_write_addr ( .clk(pclk), .rstn(presetn), .push(
        w_addr_push), .write_data({waddr_ctrl_rdata[47:45], 
        waddr_ctrl_rdata[39:36], w_write_prot_addr_id, waddr_ctrl_rdata[3:0]}), 
        .almost_full(w_addr_ff), .pop(waddr_ren), .read_data(
        r_write_prot_addr_id), .empty(w_addr_fe) );
  sync_fifo sync_fifo_read_addr ( .clk(pclk), .rstn(presetn), .push(
        r_addr_push), .write_data({raddr_ctrl_rdata[47:45], 
        raddr_ctrl_rdata[39:36], w_read_prot_addr_id, raddr_ctrl_rdata[3:0]}), 
        .almost_full(r_addr_ff), .pop(raddr_ren), .read_data(
        r_read_prot_addr_id), .empty(r_addr_fe) );
  pulse_sync_1 WPULSE_SYNC_DUT ( .clk(pclk), .rstn(presetn), .d(N94), .p(
        waddr_fifo_pop) );
  pulse_sync_0 RPULSE_SYNC_DUT ( .clk(pclk), .rstn(presetn), .d(N179), .p(
        raddr_fifo_pop) );
  FD2 waddr_calc_progress_reg ( .D(N91), .CP(pclk), .CD(presetn), .Q(
        waddr_calc_progress) );
  FD2 w_pop_reg ( .D(N90), .CP(pclk), .CD(presetn), .Q(w_pop) );
  FD2 \w_count_reg[0]  ( .D(N85), .CP(pclk), .CD(presetn), .Q(w_count[0]), 
        .QN(n549) );
  FD2 \w_count_reg[1]  ( .D(N86), .CP(pclk), .CD(presetn), .Q(w_count[1]), 
        .QN(n543) );
  FD2 \w_count_reg[2]  ( .D(N87), .CP(pclk), .CD(presetn), .Q(w_count[2]), 
        .QN(n551) );
  FD2 \w_count_reg[3]  ( .D(N88), .CP(pclk), .CD(presetn), .Q(w_count[3]), 
        .QN(n545) );
  FD2 \w_count_reg[4]  ( .D(N89), .CP(pclk), .CD(presetn), .Q(w_count[4]), 
        .QN(n547) );
  FD2 raddr_calc_progress_reg ( .D(N176), .CP(pclk), .CD(presetn), .Q(
        raddr_calc_progress) );
  FD2 r_pop_reg ( .D(N175), .CP(pclk), .CD(presetn), .Q(r_pop) );
  FD2 \r_count_reg[0]  ( .D(N170), .CP(pclk), .CD(presetn), .Q(r_count[0]), 
        .QN(n550) );
  FD2 \r_count_reg[1]  ( .D(N171), .CP(pclk), .CD(presetn), .Q(r_count[1]), 
        .QN(n544) );
  FD2 \r_count_reg[2]  ( .D(N172), .CP(pclk), .CD(presetn), .Q(r_count[2]), 
        .QN(n552) );
  FD2 \r_count_reg[3]  ( .D(N173), .CP(pclk), .CD(presetn), .Q(r_count[3]), 
        .QN(n546) );
  FD2 \r_count_reg[4]  ( .D(N174), .CP(pclk), .CD(presetn), .Q(r_count[4]), 
        .QN(n548) );
  FD2 r_addr_push_reg ( .D(N169), .CP(pclk), .CD(presetn), .Q(r_addr_push) );
  FD1 \write_next_addr_reg[1]  ( .D(n130), .CP(pclk), .Q(
        w_write_prot_addr_id[5]) );
  FD1 \write_next_addr_reg[31]  ( .D(n129), .CP(pclk), .Q(
        w_write_prot_addr_id[35]) );
  FD1 \write_next_addr_reg[30]  ( .D(n128), .CP(pclk), .Q(
        w_write_prot_addr_id[34]) );
  FD1 \write_next_addr_reg[29]  ( .D(n127), .CP(pclk), .Q(
        w_write_prot_addr_id[33]) );
  FD1 \write_next_addr_reg[28]  ( .D(n126), .CP(pclk), .Q(
        w_write_prot_addr_id[32]) );
  FD1 \write_next_addr_reg[27]  ( .D(n125), .CP(pclk), .Q(
        w_write_prot_addr_id[31]) );
  FD1 \write_next_addr_reg[26]  ( .D(n124), .CP(pclk), .Q(
        w_write_prot_addr_id[30]) );
  FD1 \write_next_addr_reg[25]  ( .D(n123), .CP(pclk), .Q(
        w_write_prot_addr_id[29]) );
  FD1 \write_next_addr_reg[24]  ( .D(n122), .CP(pclk), .Q(
        w_write_prot_addr_id[28]) );
  FD1 \write_next_addr_reg[23]  ( .D(n121), .CP(pclk), .Q(
        w_write_prot_addr_id[27]) );
  FD1 \write_next_addr_reg[22]  ( .D(n120), .CP(pclk), .Q(
        w_write_prot_addr_id[26]) );
  FD1 \write_next_addr_reg[21]  ( .D(n119), .CP(pclk), .Q(
        w_write_prot_addr_id[25]) );
  FD1 \write_next_addr_reg[20]  ( .D(n118), .CP(pclk), .Q(
        w_write_prot_addr_id[24]) );
  FD1 \write_next_addr_reg[19]  ( .D(n117), .CP(pclk), .Q(
        w_write_prot_addr_id[23]) );
  FD1 \write_next_addr_reg[18]  ( .D(n116), .CP(pclk), .Q(
        w_write_prot_addr_id[22]) );
  FD1 \write_next_addr_reg[17]  ( .D(n115), .CP(pclk), .Q(
        w_write_prot_addr_id[21]) );
  FD1 \write_next_addr_reg[16]  ( .D(n114), .CP(pclk), .Q(
        w_write_prot_addr_id[20]) );
  FD1 \write_next_addr_reg[15]  ( .D(n113), .CP(pclk), .Q(
        w_write_prot_addr_id[19]) );
  FD1 \write_next_addr_reg[14]  ( .D(n112), .CP(pclk), .Q(
        w_write_prot_addr_id[18]) );
  FD1 \write_next_addr_reg[13]  ( .D(n111), .CP(pclk), .Q(
        w_write_prot_addr_id[17]) );
  FD1 \write_next_addr_reg[12]  ( .D(n110), .CP(pclk), .Q(
        w_write_prot_addr_id[16]) );
  FD1 \write_next_addr_reg[11]  ( .D(n109), .CP(pclk), .Q(
        w_write_prot_addr_id[15]) );
  FD1 \write_next_addr_reg[10]  ( .D(n108), .CP(pclk), .Q(
        w_write_prot_addr_id[14]) );
  FD1 \write_next_addr_reg[9]  ( .D(n107), .CP(pclk), .Q(
        w_write_prot_addr_id[13]) );
  FD1 \write_next_addr_reg[8]  ( .D(n106), .CP(pclk), .Q(
        w_write_prot_addr_id[12]) );
  FD1 \write_next_addr_reg[7]  ( .D(n105), .CP(pclk), .Q(
        w_write_prot_addr_id[11]) );
  FD1 \write_next_addr_reg[6]  ( .D(n104), .CP(pclk), .Q(
        w_write_prot_addr_id[10]) );
  FD1 \write_next_addr_reg[5]  ( .D(n103), .CP(pclk), .Q(
        w_write_prot_addr_id[9]) );
  FD1 \write_next_addr_reg[4]  ( .D(n102), .CP(pclk), .Q(
        w_write_prot_addr_id[8]) );
  FD1 \write_next_addr_reg[3]  ( .D(n101), .CP(pclk), .Q(
        w_write_prot_addr_id[7]) );
  FD1 \write_next_addr_reg[2]  ( .D(n100), .CP(pclk), .Q(
        w_write_prot_addr_id[6]) );
  FD1 \write_next_addr_reg[0]  ( .D(n99), .CP(pclk), .Q(
        w_write_prot_addr_id[4]) );
  FD2 w_addr_push_reg ( .D(N84), .CP(pclk), .CD(presetn), .Q(w_addr_push) );
  FD1 \read_next_addr_reg[0]  ( .D(n98), .CP(pclk), .Q(w_read_prot_addr_id[4])
         );
  FD1 \read_next_addr_reg[31]  ( .D(n97), .CP(pclk), .Q(
        w_read_prot_addr_id[35]) );
  FD1 \read_next_addr_reg[30]  ( .D(n96), .CP(pclk), .Q(
        w_read_prot_addr_id[34]) );
  FD1 \read_next_addr_reg[29]  ( .D(n95), .CP(pclk), .Q(
        w_read_prot_addr_id[33]) );
  FD1 \read_next_addr_reg[28]  ( .D(n94), .CP(pclk), .Q(
        w_read_prot_addr_id[32]) );
  FD1 \read_next_addr_reg[27]  ( .D(n93), .CP(pclk), .Q(
        w_read_prot_addr_id[31]) );
  FD1 \read_next_addr_reg[26]  ( .D(n92), .CP(pclk), .Q(
        w_read_prot_addr_id[30]) );
  FD1 \read_next_addr_reg[25]  ( .D(n91), .CP(pclk), .Q(
        w_read_prot_addr_id[29]) );
  FD1 \read_next_addr_reg[24]  ( .D(n90), .CP(pclk), .Q(
        w_read_prot_addr_id[28]) );
  FD1 \read_next_addr_reg[23]  ( .D(n89), .CP(pclk), .Q(
        w_read_prot_addr_id[27]) );
  FD1 \read_next_addr_reg[22]  ( .D(n88), .CP(pclk), .Q(
        w_read_prot_addr_id[26]) );
  FD1 \read_next_addr_reg[21]  ( .D(n87), .CP(pclk), .Q(
        w_read_prot_addr_id[25]) );
  FD1 \read_next_addr_reg[20]  ( .D(n86), .CP(pclk), .Q(
        w_read_prot_addr_id[24]) );
  FD1 \read_next_addr_reg[19]  ( .D(n85), .CP(pclk), .Q(
        w_read_prot_addr_id[23]) );
  FD1 \read_next_addr_reg[18]  ( .D(n84), .CP(pclk), .Q(
        w_read_prot_addr_id[22]) );
  FD1 \read_next_addr_reg[17]  ( .D(n83), .CP(pclk), .Q(
        w_read_prot_addr_id[21]) );
  FD1 \read_next_addr_reg[16]  ( .D(n82), .CP(pclk), .Q(
        w_read_prot_addr_id[20]) );
  FD1 \read_next_addr_reg[15]  ( .D(n81), .CP(pclk), .Q(
        w_read_prot_addr_id[19]) );
  FD1 \read_next_addr_reg[14]  ( .D(n80), .CP(pclk), .Q(
        w_read_prot_addr_id[18]) );
  FD1 \read_next_addr_reg[13]  ( .D(n79), .CP(pclk), .Q(
        w_read_prot_addr_id[17]) );
  FD1 \read_next_addr_reg[12]  ( .D(n78), .CP(pclk), .Q(
        w_read_prot_addr_id[16]) );
  FD1 \read_next_addr_reg[11]  ( .D(n77), .CP(pclk), .Q(
        w_read_prot_addr_id[15]) );
  FD1 \read_next_addr_reg[10]  ( .D(n76), .CP(pclk), .Q(
        w_read_prot_addr_id[14]) );
  FD1 \read_next_addr_reg[9]  ( .D(n75), .CP(pclk), .Q(w_read_prot_addr_id[13]) );
  FD1 \read_next_addr_reg[8]  ( .D(n74), .CP(pclk), .Q(w_read_prot_addr_id[12]) );
  FD1 \read_next_addr_reg[7]  ( .D(n73), .CP(pclk), .Q(w_read_prot_addr_id[11]) );
  FD1 \read_next_addr_reg[6]  ( .D(n72), .CP(pclk), .Q(w_read_prot_addr_id[10]) );
  FD1 \read_next_addr_reg[5]  ( .D(n71), .CP(pclk), .Q(w_read_prot_addr_id[9])
         );
  FD1 \read_next_addr_reg[4]  ( .D(n70), .CP(pclk), .Q(w_read_prot_addr_id[8])
         );
  FD1 \read_next_addr_reg[3]  ( .D(n69), .CP(pclk), .Q(w_read_prot_addr_id[7])
         );
  FD1 \read_next_addr_reg[2]  ( .D(n68), .CP(pclk), .Q(w_read_prot_addr_id[6])
         );
  FD1 \read_next_addr_reg[1]  ( .D(n67), .CP(pclk), .Q(w_read_prot_addr_id[5])
         );
  AO2 U4 ( .A(N93), .B(N39), .C(w_write_prot_addr_id[5]), .D(n554), .Z(n1) );
  AO2 U6 ( .A(N93), .B(N69), .C(w_write_prot_addr_id[35]), .D(n554), .Z(n2) );
  AO2 U8 ( .A(N93), .B(N68), .C(w_write_prot_addr_id[34]), .D(n554), .Z(n3) );
  AO2 U10 ( .A(N93), .B(N67), .C(w_write_prot_addr_id[33]), .D(n554), .Z(n4)
         );
  AO2 U12 ( .A(N93), .B(N66), .C(w_write_prot_addr_id[32]), .D(n554), .Z(n5)
         );
  AO2 U14 ( .A(N93), .B(N65), .C(w_write_prot_addr_id[31]), .D(n554), .Z(n6)
         );
  AO2 U16 ( .A(N93), .B(N64), .C(w_write_prot_addr_id[30]), .D(n554), .Z(n7)
         );
  AO2 U18 ( .A(N93), .B(N63), .C(w_write_prot_addr_id[29]), .D(n554), .Z(n8)
         );
  AO2 U20 ( .A(N93), .B(N62), .C(w_write_prot_addr_id[28]), .D(n554), .Z(n9)
         );
  AO2 U22 ( .A(N93), .B(N61), .C(w_write_prot_addr_id[27]), .D(n554), .Z(n10)
         );
  AO2 U24 ( .A(N93), .B(N60), .C(w_write_prot_addr_id[26]), .D(n554), .Z(n11)
         );
  AO2 U26 ( .A(N93), .B(N59), .C(w_write_prot_addr_id[25]), .D(n554), .Z(n12)
         );
  AO2 U28 ( .A(N93), .B(N58), .C(w_write_prot_addr_id[24]), .D(n554), .Z(n13)
         );
  AO2 U30 ( .A(N93), .B(N57), .C(w_write_prot_addr_id[23]), .D(n554), .Z(n14)
         );
  AO2 U32 ( .A(N93), .B(N56), .C(w_write_prot_addr_id[22]), .D(n554), .Z(n15)
         );
  AO2 U34 ( .A(N93), .B(N55), .C(w_write_prot_addr_id[21]), .D(n554), .Z(n16)
         );
  AO2 U36 ( .A(N93), .B(N54), .C(w_write_prot_addr_id[20]), .D(n554), .Z(n17)
         );
  AO2 U38 ( .A(N93), .B(N53), .C(w_write_prot_addr_id[19]), .D(n554), .Z(n18)
         );
  AO2 U40 ( .A(N93), .B(N52), .C(w_write_prot_addr_id[18]), .D(n554), .Z(n19)
         );
  AO2 U42 ( .A(N93), .B(N51), .C(w_write_prot_addr_id[17]), .D(n554), .Z(n20)
         );
  AO2 U44 ( .A(N93), .B(N50), .C(w_write_prot_addr_id[16]), .D(n554), .Z(n21)
         );
  AO2 U46 ( .A(N93), .B(N49), .C(w_write_prot_addr_id[15]), .D(n554), .Z(n22)
         );
  AO2 U48 ( .A(N93), .B(N48), .C(w_write_prot_addr_id[14]), .D(n554), .Z(n23)
         );
  AO2 U50 ( .A(N93), .B(N47), .C(w_write_prot_addr_id[13]), .D(n554), .Z(n24)
         );
  AO2 U52 ( .A(N93), .B(N46), .C(w_write_prot_addr_id[12]), .D(n554), .Z(n25)
         );
  AO2 U54 ( .A(N93), .B(N45), .C(w_write_prot_addr_id[11]), .D(n554), .Z(n26)
         );
  AO2 U56 ( .A(N93), .B(N44), .C(w_write_prot_addr_id[10]), .D(n554), .Z(n27)
         );
  AO2 U58 ( .A(N93), .B(N43), .C(w_write_prot_addr_id[9]), .D(n554), .Z(n28)
         );
  AO2 U60 ( .A(N93), .B(N42), .C(w_write_prot_addr_id[8]), .D(n554), .Z(n29)
         );
  AO2 U62 ( .A(N93), .B(N41), .C(w_write_prot_addr_id[7]), .D(n554), .Z(n30)
         );
  AO2 U64 ( .A(N93), .B(N40), .C(w_write_prot_addr_id[6]), .D(n554), .Z(n31)
         );
  AO2 U66 ( .A(N93), .B(N38), .C(w_write_prot_addr_id[4]), .D(n554), .Z(n33)
         );
  AO2 U69 ( .A(N178), .B(N123), .C(w_read_prot_addr_id[4]), .D(n553), .Z(n34)
         );
  AO2 U71 ( .A(N178), .B(N154), .C(w_read_prot_addr_id[35]), .D(n553), .Z(n35)
         );
  AO2 U73 ( .A(N178), .B(N153), .C(w_read_prot_addr_id[34]), .D(n553), .Z(n36)
         );
  AO2 U75 ( .A(N178), .B(N152), .C(w_read_prot_addr_id[33]), .D(n553), .Z(n37)
         );
  AO2 U77 ( .A(N178), .B(N151), .C(w_read_prot_addr_id[32]), .D(n553), .Z(n38)
         );
  AO2 U79 ( .A(N178), .B(N150), .C(w_read_prot_addr_id[31]), .D(n553), .Z(n39)
         );
  AO2 U81 ( .A(N178), .B(N149), .C(w_read_prot_addr_id[30]), .D(n553), .Z(n40)
         );
  AO2 U83 ( .A(N178), .B(N148), .C(w_read_prot_addr_id[29]), .D(n553), .Z(n41)
         );
  AO2 U85 ( .A(N178), .B(N147), .C(w_read_prot_addr_id[28]), .D(n553), .Z(n42)
         );
  AO2 U87 ( .A(N178), .B(N146), .C(w_read_prot_addr_id[27]), .D(n553), .Z(n43)
         );
  AO2 U89 ( .A(N178), .B(N145), .C(w_read_prot_addr_id[26]), .D(n553), .Z(n44)
         );
  AO2 U91 ( .A(N178), .B(N144), .C(w_read_prot_addr_id[25]), .D(n553), .Z(n45)
         );
  AO2 U93 ( .A(N178), .B(N143), .C(w_read_prot_addr_id[24]), .D(n553), .Z(n46)
         );
  AO2 U95 ( .A(N178), .B(N142), .C(w_read_prot_addr_id[23]), .D(n553), .Z(n47)
         );
  AO2 U97 ( .A(N178), .B(N141), .C(w_read_prot_addr_id[22]), .D(n553), .Z(n48)
         );
  AO2 U99 ( .A(N178), .B(N140), .C(w_read_prot_addr_id[21]), .D(n553), .Z(n49)
         );
  AO2 U101 ( .A(N178), .B(N139), .C(w_read_prot_addr_id[20]), .D(n553), .Z(n50) );
  AO2 U103 ( .A(N178), .B(N138), .C(w_read_prot_addr_id[19]), .D(n553), .Z(n51) );
  AO2 U105 ( .A(N178), .B(N137), .C(w_read_prot_addr_id[18]), .D(n553), .Z(n52) );
  AO2 U107 ( .A(N178), .B(N136), .C(w_read_prot_addr_id[17]), .D(n553), .Z(n53) );
  AO2 U109 ( .A(N178), .B(N135), .C(w_read_prot_addr_id[16]), .D(n553), .Z(n54) );
  AO2 U111 ( .A(N178), .B(N134), .C(w_read_prot_addr_id[15]), .D(n553), .Z(n55) );
  AO2 U113 ( .A(N178), .B(N133), .C(w_read_prot_addr_id[14]), .D(n553), .Z(n56) );
  AO2 U115 ( .A(N178), .B(N132), .C(w_read_prot_addr_id[13]), .D(n553), .Z(n57) );
  AO2 U117 ( .A(N178), .B(N131), .C(w_read_prot_addr_id[12]), .D(n553), .Z(n58) );
  AO2 U119 ( .A(N178), .B(N130), .C(w_read_prot_addr_id[11]), .D(n553), .Z(n59) );
  AO2 U121 ( .A(N178), .B(N129), .C(w_read_prot_addr_id[10]), .D(n553), .Z(n60) );
  AO2 U123 ( .A(N178), .B(N128), .C(w_read_prot_addr_id[9]), .D(n553), .Z(n61)
         );
  AO2 U125 ( .A(N178), .B(N127), .C(w_read_prot_addr_id[8]), .D(n553), .Z(n62)
         );
  AO2 U127 ( .A(N178), .B(N126), .C(w_read_prot_addr_id[7]), .D(n553), .Z(n63)
         );
  AO2 U129 ( .A(N178), .B(N125), .C(w_read_prot_addr_id[6]), .D(n553), .Z(n64)
         );
  AO2 U131 ( .A(N178), .B(N124), .C(w_read_prot_addr_id[5]), .D(n553), .Z(n66)
         );
  IVA U133 ( .A(presetn), .Z(N95) );
  ND2 U167 ( .A(n544), .B(raddr_ctrl_rdata[37]), .Z(n145) );
  AO4 U169 ( .A(raddr_ctrl_rdata[36]), .B(n146), .C(n544), .D(
        raddr_ctrl_rdata[37]), .Z(n147) );
  IVA U171 ( .A(raddr_ctrl_rdata[39]), .Z(n151) );
  AO3 U174 ( .A(raddr_ctrl_rdata[38]), .B(n150), .C(n149), .D(n148), .Z(n153)
         );
  ND2 U197 ( .A(n543), .B(waddr_ctrl_rdata[37]), .Z(n166) );
  AO4 U199 ( .A(waddr_ctrl_rdata[36]), .B(n167), .C(n543), .D(
        waddr_ctrl_rdata[37]), .Z(n168) );
  IVA U201 ( .A(waddr_ctrl_rdata[39]), .Z(n172) );
  AO3 U204 ( .A(waddr_ctrl_rdata[38]), .B(n171), .C(n170), .D(n169), .Z(n174)
         );
  NR4 U227 ( .A(r_addr_ff), .B(r_pop), .C(raddr_calc_progress), .D(
        raddr_fifo_empty), .Z(N179) );
  NR4 U228 ( .A(w_addr_ff), .B(w_pop), .C(waddr_calc_progress), .D(
        waddr_fifo_empty), .Z(N94) );
  NR2 U208 ( .A(w_addr_ff), .B(n184), .Z(N84) );
  NR2 U178 ( .A(r_addr_ff), .B(n163), .Z(N169) );
  IVP U3 ( .A(N169), .Z(n542) );
  NR2 U5 ( .A(n542), .B(N95), .Z(N178) );
  AO7 U7 ( .A(r_count[3]), .B(n151), .C(n153), .Z(n32) );
  ND2 U9 ( .A(n32), .B(n548), .Z(n163) );
  IVP U11 ( .A(N84), .Z(n526) );
  NR2 U13 ( .A(n526), .B(N95), .Z(N93) );
  AO7 U15 ( .A(w_count[3]), .B(n172), .C(n174), .Z(n65) );
  ND2 U17 ( .A(n65), .B(n547), .Z(n184) );
  IVP U19 ( .A(N178), .Z(n553) );
  IVP U21 ( .A(N93), .Z(n554) );
  AO2 U23 ( .A(n526), .B(w_pop), .C(n184), .D(waddr_fifo_pop), .Z(n131) );
  IVP U25 ( .A(n131), .Z(N90) );
  AO2 U27 ( .A(n542), .B(r_pop), .C(n163), .D(raddr_fifo_pop), .Z(n132) );
  IVP U29 ( .A(n132), .Z(N175) );
  IVP U31 ( .A(n1), .Z(n130) );
  IVP U33 ( .A(n2), .Z(n129) );
  IVP U35 ( .A(n3), .Z(n128) );
  IVP U37 ( .A(n4), .Z(n127) );
  IVP U39 ( .A(n5), .Z(n126) );
  IVP U41 ( .A(n6), .Z(n125) );
  IVP U43 ( .A(n7), .Z(n124) );
  IVP U45 ( .A(n8), .Z(n123) );
  IVP U47 ( .A(n9), .Z(n122) );
  IVP U49 ( .A(n10), .Z(n121) );
  IVP U51 ( .A(n11), .Z(n120) );
  IVP U53 ( .A(n12), .Z(n119) );
  IVP U55 ( .A(n13), .Z(n118) );
  IVP U57 ( .A(n14), .Z(n117) );
  IVP U59 ( .A(n15), .Z(n116) );
  IVP U61 ( .A(n16), .Z(n115) );
  IVP U63 ( .A(n17), .Z(n114) );
  IVP U65 ( .A(n18), .Z(n113) );
  IVP U67 ( .A(n19), .Z(n112) );
  IVP U68 ( .A(n20), .Z(n111) );
  IVP U70 ( .A(n21), .Z(n110) );
  IVP U72 ( .A(n22), .Z(n109) );
  IVP U74 ( .A(n23), .Z(n108) );
  IVP U76 ( .A(n24), .Z(n107) );
  IVP U78 ( .A(n25), .Z(n106) );
  IVP U80 ( .A(n26), .Z(n105) );
  IVP U82 ( .A(n27), .Z(n104) );
  IVP U84 ( .A(n28), .Z(n103) );
  IVP U86 ( .A(n29), .Z(n102) );
  IVP U88 ( .A(n30), .Z(n101) );
  IVP U90 ( .A(n31), .Z(n100) );
  IVP U92 ( .A(n33), .Z(n99) );
  IVP U94 ( .A(n34), .Z(n98) );
  IVP U96 ( .A(n35), .Z(n97) );
  IVP U98 ( .A(n60), .Z(n72) );
  IVP U100 ( .A(n36), .Z(n96) );
  IVP U102 ( .A(n37), .Z(n95) );
  IVP U104 ( .A(n38), .Z(n94) );
  IVP U106 ( .A(n39), .Z(n93) );
  IVP U108 ( .A(n40), .Z(n92) );
  IVP U110 ( .A(n41), .Z(n91) );
  IVP U112 ( .A(n42), .Z(n90) );
  IVP U114 ( .A(n43), .Z(n89) );
  IVP U116 ( .A(n44), .Z(n88) );
  IVP U118 ( .A(n45), .Z(n87) );
  IVP U120 ( .A(n46), .Z(n86) );
  IVP U122 ( .A(n47), .Z(n85) );
  IVP U124 ( .A(n48), .Z(n84) );
  IVP U126 ( .A(n49), .Z(n83) );
  IVP U128 ( .A(n50), .Z(n82) );
  IVP U130 ( .A(n51), .Z(n81) );
  IVP U132 ( .A(n52), .Z(n80) );
  IVP U134 ( .A(n53), .Z(n79) );
  IVP U135 ( .A(n54), .Z(n78) );
  IVP U136 ( .A(n55), .Z(n77) );
  IVP U137 ( .A(n56), .Z(n76) );
  IVP U138 ( .A(n57), .Z(n75) );
  IVP U139 ( .A(n58), .Z(n74) );
  IVP U140 ( .A(n59), .Z(n73) );
  IVP U141 ( .A(n61), .Z(n71) );
  IVP U142 ( .A(n62), .Z(n70) );
  IVP U143 ( .A(n63), .Z(n69) );
  IVP U144 ( .A(n64), .Z(n68) );
  IVP U145 ( .A(n66), .Z(n67) );
  AO7 U146 ( .A(raddr_ctrl_rdata[43]), .B(raddr_ctrl_rdata[44]), .C(
        raddr_ctrl_rdata[41]), .Z(n185) );
  IVP U147 ( .A(raddr_ctrl_rdata[42]), .Z(n136) );
  ND2 U148 ( .A(raddr_ctrl_rdata[40]), .B(n136), .Z(n134) );
  NR2 U149 ( .A(n185), .B(n134), .Z(n214) );
  IVP U150 ( .A(n185), .Z(n216) );
  NR2 U151 ( .A(raddr_ctrl_rdata[42]), .B(raddr_ctrl_rdata[40]), .Z(n138) );
  ND2 U152 ( .A(n216), .B(n138), .Z(n192) );
  IVP U153 ( .A(n192), .Z(n141) );
  AO2 U154 ( .A(r_count[1]), .B(n214), .C(r_count[2]), .D(n141), .Z(n205) );
  NR2 U155 ( .A(raddr_ctrl_rdata[43]), .B(raddr_ctrl_rdata[44]), .Z(n133) );
  NR2 U156 ( .A(raddr_ctrl_rdata[41]), .B(n133), .Z(n180) );
  IVP U157 ( .A(n180), .Z(n137) );
  NR2 U158 ( .A(n137), .B(n134), .Z(n179) );
  IVP U159 ( .A(n179), .Z(n155) );
  NR2 U160 ( .A(n546), .B(n155), .Z(n135) );
  ND2 U161 ( .A(n135), .B(raddr_ctrl_rdata[8]), .Z(n202) );
  AO7 U162 ( .A(n135), .B(raddr_ctrl_rdata[8]), .C(n202), .Z(n204) );
  EN U163 ( .A(n205), .B(n204), .Z(n196) );
  OR2P U164 ( .A(n136), .B(raddr_ctrl_rdata[40]), .Z(n183) );
  NR2 U165 ( .A(n183), .B(n137), .Z(n232) );
  NR2 U166 ( .A(n552), .B(n155), .Z(n143) );
  ND2 U168 ( .A(n143), .B(raddr_ctrl_rdata[7]), .Z(n142) );
  IVP U170 ( .A(n142), .Z(n140) );
  ND2 U172 ( .A(n180), .B(n138), .Z(n175) );
  NR2 U173 ( .A(n548), .B(n175), .Z(n139) );
  AO1P U175 ( .A(n232), .B(r_count[0]), .C(n140), .D(n139), .Z(n195) );
  AN3 U176 ( .A(r_count[0]), .B(n179), .C(raddr_ctrl_rdata[5]), .Z(n161) );
  NR2 U177 ( .A(n544), .B(n155), .Z(n159) );
  AO2 U179 ( .A(r_count[1]), .B(n141), .C(n161), .D(n159), .Z(n164) );
  AO7 U180 ( .A(n143), .B(raddr_ctrl_rdata[7]), .C(n142), .Z(n162) );
  NR2 U181 ( .A(n164), .B(n162), .Z(n177) );
  NR2 U182 ( .A(n550), .B(n192), .Z(n144) );
  ND2 U183 ( .A(n144), .B(raddr_ctrl_rdata[6]), .Z(n173) );
  IVP U184 ( .A(n173), .Z(n154) );
  NR2 U185 ( .A(n144), .B(raddr_ctrl_rdata[6]), .Z(n152) );
  NR2 U186 ( .A(n154), .B(n152), .Z(n504) );
  NR2 U187 ( .A(n550), .B(n155), .Z(n156) );
  NR2 U188 ( .A(n156), .B(raddr_ctrl_rdata[5]), .Z(n157) );
  NR2 U189 ( .A(n161), .B(n157), .Z(n506) );
  NR2 U190 ( .A(n544), .B(n175), .Z(n505) );
  OR2P U191 ( .A(n550), .B(n175), .Z(n509) );
  IVP U192 ( .A(raddr_ctrl_rdata[4]), .Z(n508) );
  NR2 U193 ( .A(n509), .B(n508), .Z(n507) );
  NR2 U194 ( .A(n552), .B(n175), .Z(n158) );
  NR2 U195 ( .A(n159), .B(n158), .Z(n160) );
  EN U196 ( .A(n161), .B(n160), .Z(n502) );
  AO6 U198 ( .A(n164), .B(n162), .C(n177), .Z(n500) );
  ND2 U200 ( .A(n214), .B(r_count[0]), .Z(n165) );
  AO3 U202 ( .A(n175), .B(n546), .C(n173), .D(n165), .Z(n499) );
  NR2 U203 ( .A(n177), .B(n176), .Z(n194) );
  IVP U205 ( .A(n178), .Z(N127) );
  ND2 U206 ( .A(r_count[4]), .B(n179), .Z(n200) );
  NR2 U207 ( .A(n202), .B(n200), .Z(n182) );
  AN2P U209 ( .A(raddr_ctrl_rdata[42]), .B(raddr_ctrl_rdata[40]), .Z(n215) );
  ND2 U210 ( .A(n180), .B(n215), .Z(n242) );
  AO4 U211 ( .A(n544), .B(n242), .C(n548), .D(n192), .Z(n181) );
  AO1P U212 ( .A(n232), .B(r_count[2]), .C(n182), .D(n181), .Z(n189) );
  NR2 U213 ( .A(n185), .B(n183), .Z(n212) );
  ND2 U214 ( .A(n212), .B(r_count[0]), .Z(n187) );
  ND2 U215 ( .A(n214), .B(r_count[3]), .Z(n186) );
  ND2 U216 ( .A(n187), .B(n186), .Z(n224) );
  EN U217 ( .A(n224), .B(raddr_ctrl_rdata[10]), .Z(n188) );
  NR2 U218 ( .A(n189), .B(n188), .Z(n223) );
  IVP U219 ( .A(n223), .Z(n191) );
  ND2 U220 ( .A(n189), .B(n188), .Z(n190) );
  ND2 U221 ( .A(n191), .B(n190), .Z(n227) );
  AO4 U222 ( .A(n242), .B(n550), .C(n546), .D(n192), .Z(n193) );
  ND2 U223 ( .A(r_count[1]), .B(n232), .Z(n199) );
  EN U224 ( .A(n193), .B(raddr_ctrl_rdata[9]), .Z(n198) );
  NR2 U225 ( .A(n199), .B(n198), .Z(n197) );
  AO6 U226 ( .A(raddr_ctrl_rdata[9]), .B(n193), .C(n197), .Z(n226) );
  FA1A U229 ( .A(n196), .B(n195), .CI(n194), .CO(n498), .S(n178) );
  AO6 U230 ( .A(n199), .B(n198), .C(n197), .Z(n209) );
  ND2 U231 ( .A(r_count[2]), .B(n214), .Z(n201) );
  ND2 U232 ( .A(n201), .B(n200), .Z(n203) );
  EN U233 ( .A(n203), .B(n202), .Z(n208) );
  NR2 U234 ( .A(n205), .B(n204), .Z(n207) );
  IVP U235 ( .A(n206), .Z(n497) );
  NR2 U236 ( .A(n498), .B(n497), .Z(n496) );
  FA1A U237 ( .A(n209), .B(n208), .CI(n207), .CO(n210), .S(n206) );
  NR2 U238 ( .A(n496), .B(n210), .Z(n225) );
  IVP U239 ( .A(n211), .Z(N129) );
  IVP U240 ( .A(n212), .Z(n251) );
  AO4 U241 ( .A(n544), .B(n251), .C(n552), .D(n242), .Z(n213) );
  AO6 U242 ( .A(r_count[4]), .B(n214), .C(n213), .Z(n220) );
  ND2 U243 ( .A(n216), .B(n215), .Z(n438) );
  IVP U244 ( .A(n438), .Z(n437) );
  ND2 U245 ( .A(r_count[0]), .B(n437), .Z(n218) );
  ND2 U246 ( .A(r_count[3]), .B(n232), .Z(n217) );
  ND2 U247 ( .A(n218), .B(n217), .Z(n237) );
  EN U248 ( .A(n237), .B(raddr_ctrl_rdata[11]), .Z(n219) );
  NR2 U249 ( .A(n220), .B(n219), .Z(n236) );
  IVP U250 ( .A(n236), .Z(n222) );
  ND2 U251 ( .A(n220), .B(n219), .Z(n221) );
  ND2 U252 ( .A(n222), .B(n221), .Z(n240) );
  AO6 U253 ( .A(raddr_ctrl_rdata[10]), .B(n224), .C(n223), .Z(n239) );
  FA1A U254 ( .A(n227), .B(n226), .CI(n225), .CO(n238), .S(n211) );
  IVP U255 ( .A(n228), .Z(N130) );
  NR2 U256 ( .A(n242), .B(n546), .Z(n229) );
  ND2 U257 ( .A(n229), .B(raddr_ctrl_rdata[12]), .Z(n248) );
  IVP U258 ( .A(n248), .Z(n231) );
  NR2 U259 ( .A(n229), .B(raddr_ctrl_rdata[12]), .Z(n230) );
  NR2 U260 ( .A(n231), .B(n230), .Z(n235) );
  AO2 U261 ( .A(r_count[1]), .B(n437), .C(r_count[4]), .D(n232), .Z(n233) );
  AO7 U262 ( .A(n251), .B(n552), .C(n233), .Z(n234) );
  ND2 U263 ( .A(n234), .B(raddr_ctrl_rdata[12]), .Z(n255) );
  AO7 U264 ( .A(n235), .B(n234), .C(n255), .Z(n246) );
  AO6 U265 ( .A(raddr_ctrl_rdata[11]), .B(n237), .C(n236), .Z(n245) );
  FA1A U266 ( .A(n240), .B(n239), .CI(n238), .CO(n244), .S(n228) );
  IVP U267 ( .A(n241), .Z(N131) );
  IVP U268 ( .A(raddr_ctrl_rdata[13]), .Z(n250) );
  AO4 U269 ( .A(n251), .B(n546), .C(n242), .D(n548), .Z(n243) );
  AO6 U270 ( .A(r_count[2]), .B(n437), .C(n243), .Z(n249) );
  FA1A U271 ( .A(n246), .B(n245), .CI(n244), .CO(n253), .S(n241) );
  IVP U272 ( .A(n247), .Z(N132) );
  FA1A U273 ( .A(n250), .B(n249), .CI(n248), .CO(n445), .S(n254) );
  NR2 U274 ( .A(n438), .B(n546), .Z(n442) );
  NR2 U275 ( .A(n251), .B(n548), .Z(n441) );
  IVP U276 ( .A(n252), .Z(n444) );
  FA1A U277 ( .A(n255), .B(n254), .CI(n253), .CO(n443), .S(n247) );
  IVP U278 ( .A(n256), .Z(N133) );
  AO7 U279 ( .A(waddr_ctrl_rdata[43]), .B(waddr_ctrl_rdata[44]), .C(
        waddr_ctrl_rdata[41]), .Z(n291) );
  IVP U280 ( .A(waddr_ctrl_rdata[42]), .Z(n260) );
  ND2 U281 ( .A(waddr_ctrl_rdata[40]), .B(n260), .Z(n258) );
  NR2 U282 ( .A(n291), .B(n258), .Z(n320) );
  IVP U283 ( .A(n291), .Z(n322) );
  NR2 U284 ( .A(waddr_ctrl_rdata[42]), .B(waddr_ctrl_rdata[40]), .Z(n262) );
  ND2 U285 ( .A(n322), .B(n262), .Z(n298) );
  IVP U286 ( .A(n298), .Z(n265) );
  AO2 U287 ( .A(w_count[1]), .B(n320), .C(w_count[2]), .D(n265), .Z(n311) );
  NR2 U288 ( .A(waddr_ctrl_rdata[43]), .B(waddr_ctrl_rdata[44]), .Z(n257) );
  NR2 U289 ( .A(waddr_ctrl_rdata[41]), .B(n257), .Z(n287) );
  IVP U290 ( .A(n287), .Z(n261) );
  NR2 U291 ( .A(n261), .B(n258), .Z(n286) );
  IVP U292 ( .A(n286), .Z(n271) );
  NR2 U293 ( .A(n545), .B(n271), .Z(n259) );
  ND2 U294 ( .A(n259), .B(waddr_ctrl_rdata[8]), .Z(n308) );
  AO7 U295 ( .A(n259), .B(waddr_ctrl_rdata[8]), .C(n308), .Z(n310) );
  EN U296 ( .A(n311), .B(n310), .Z(n302) );
  OR2P U297 ( .A(n260), .B(waddr_ctrl_rdata[40]), .Z(n290) );
  NR2 U298 ( .A(n290), .B(n261), .Z(n338) );
  NR2 U299 ( .A(n551), .B(n271), .Z(n267) );
  ND2 U300 ( .A(n267), .B(waddr_ctrl_rdata[7]), .Z(n266) );
  IVP U301 ( .A(n266), .Z(n264) );
  ND2 U302 ( .A(n287), .B(n262), .Z(n282) );
  NR2 U303 ( .A(n547), .B(n282), .Z(n263) );
  AO1P U304 ( .A(n338), .B(w_count[0]), .C(n264), .D(n263), .Z(n301) );
  AN3 U305 ( .A(w_count[0]), .B(n286), .C(waddr_ctrl_rdata[5]), .Z(n277) );
  NR2 U306 ( .A(n543), .B(n271), .Z(n275) );
  AO2 U307 ( .A(w_count[1]), .B(n265), .C(n277), .D(n275), .Z(n279) );
  AO7 U308 ( .A(n267), .B(waddr_ctrl_rdata[7]), .C(n266), .Z(n278) );
  NR2 U309 ( .A(n279), .B(n278), .Z(n284) );
  NR2 U310 ( .A(n549), .B(n298), .Z(n268) );
  ND2 U311 ( .A(n268), .B(waddr_ctrl_rdata[6]), .Z(n281) );
  IVP U312 ( .A(n281), .Z(n270) );
  NR2 U313 ( .A(n268), .B(waddr_ctrl_rdata[6]), .Z(n269) );
  NR2 U314 ( .A(n270), .B(n269), .Z(n430) );
  NR2 U315 ( .A(n549), .B(n271), .Z(n272) );
  NR2 U316 ( .A(n272), .B(waddr_ctrl_rdata[5]), .Z(n273) );
  NR2 U317 ( .A(n277), .B(n273), .Z(n432) );
  NR2 U318 ( .A(n543), .B(n282), .Z(n431) );
  OR2P U319 ( .A(n549), .B(n282), .Z(n435) );
  IVP U320 ( .A(waddr_ctrl_rdata[4]), .Z(n434) );
  NR2 U321 ( .A(n435), .B(n434), .Z(n433) );
  NR2 U322 ( .A(n551), .B(n282), .Z(n274) );
  NR2 U323 ( .A(n275), .B(n274), .Z(n276) );
  EN U324 ( .A(n277), .B(n276), .Z(n428) );
  AO6 U325 ( .A(n279), .B(n278), .C(n284), .Z(n426) );
  ND2 U326 ( .A(n320), .B(w_count[0]), .Z(n280) );
  AO3 U327 ( .A(n282), .B(n545), .C(n281), .D(n280), .Z(n425) );
  NR2 U328 ( .A(n284), .B(n283), .Z(n300) );
  IVP U329 ( .A(n285), .Z(N42) );
  ND2 U330 ( .A(w_count[4]), .B(n286), .Z(n306) );
  NR2 U331 ( .A(n308), .B(n306), .Z(n289) );
  AN2P U332 ( .A(waddr_ctrl_rdata[42]), .B(waddr_ctrl_rdata[40]), .Z(n321) );
  ND2 U333 ( .A(n287), .B(n321), .Z(n348) );
  AO4 U334 ( .A(n543), .B(n348), .C(n547), .D(n298), .Z(n288) );
  AO1P U335 ( .A(n338), .B(w_count[2]), .C(n289), .D(n288), .Z(n295) );
  NR2 U336 ( .A(n291), .B(n290), .Z(n318) );
  ND2 U337 ( .A(n318), .B(w_count[0]), .Z(n293) );
  ND2 U338 ( .A(n320), .B(w_count[3]), .Z(n292) );
  ND2 U339 ( .A(n293), .B(n292), .Z(n330) );
  EN U340 ( .A(n330), .B(waddr_ctrl_rdata[10]), .Z(n294) );
  NR2 U341 ( .A(n295), .B(n294), .Z(n329) );
  IVP U342 ( .A(n329), .Z(n297) );
  ND2 U343 ( .A(n295), .B(n294), .Z(n296) );
  ND2 U344 ( .A(n297), .B(n296), .Z(n333) );
  AO4 U345 ( .A(n348), .B(n549), .C(n545), .D(n298), .Z(n299) );
  ND2 U346 ( .A(w_count[1]), .B(n338), .Z(n305) );
  EN U347 ( .A(n299), .B(waddr_ctrl_rdata[9]), .Z(n304) );
  NR2 U348 ( .A(n305), .B(n304), .Z(n303) );
  AO6 U349 ( .A(waddr_ctrl_rdata[9]), .B(n299), .C(n303), .Z(n332) );
  FA1A U350 ( .A(n302), .B(n301), .CI(n300), .CO(n424), .S(n285) );
  AO6 U351 ( .A(n305), .B(n304), .C(n303), .Z(n315) );
  ND2 U352 ( .A(w_count[2]), .B(n320), .Z(n307) );
  ND2 U353 ( .A(n307), .B(n306), .Z(n309) );
  EN U354 ( .A(n309), .B(n308), .Z(n314) );
  NR2 U355 ( .A(n311), .B(n310), .Z(n313) );
  IVP U356 ( .A(n312), .Z(n423) );
  NR2 U357 ( .A(n424), .B(n423), .Z(n422) );
  FA1A U358 ( .A(n315), .B(n314), .CI(n313), .CO(n316), .S(n312) );
  NR2 U359 ( .A(n422), .B(n316), .Z(n331) );
  IVP U360 ( .A(n317), .Z(N44) );
  IVP U361 ( .A(n318), .Z(n357) );
  AO4 U362 ( .A(n543), .B(n357), .C(n551), .D(n348), .Z(n319) );
  AO6 U363 ( .A(w_count[4]), .B(n320), .C(n319), .Z(n326) );
  ND2 U364 ( .A(n322), .B(n321), .Z(n364) );
  IVP U365 ( .A(n364), .Z(n363) );
  ND2 U366 ( .A(w_count[0]), .B(n363), .Z(n324) );
  ND2 U367 ( .A(w_count[3]), .B(n338), .Z(n323) );
  ND2 U368 ( .A(n324), .B(n323), .Z(n343) );
  EN U369 ( .A(n343), .B(waddr_ctrl_rdata[11]), .Z(n325) );
  NR2 U370 ( .A(n326), .B(n325), .Z(n342) );
  IVP U371 ( .A(n342), .Z(n328) );
  ND2 U372 ( .A(n326), .B(n325), .Z(n327) );
  ND2 U373 ( .A(n328), .B(n327), .Z(n346) );
  AO6 U374 ( .A(waddr_ctrl_rdata[10]), .B(n330), .C(n329), .Z(n345) );
  FA1A U375 ( .A(n333), .B(n332), .CI(n331), .CO(n344), .S(n317) );
  IVP U376 ( .A(n334), .Z(N45) );
  NR2 U377 ( .A(n348), .B(n545), .Z(n335) );
  ND2 U378 ( .A(n335), .B(waddr_ctrl_rdata[12]), .Z(n354) );
  IVP U379 ( .A(n354), .Z(n337) );
  NR2 U380 ( .A(n335), .B(waddr_ctrl_rdata[12]), .Z(n336) );
  NR2 U381 ( .A(n337), .B(n336), .Z(n341) );
  AO2 U382 ( .A(w_count[1]), .B(n363), .C(w_count[4]), .D(n338), .Z(n339) );
  AO7 U383 ( .A(n357), .B(n551), .C(n339), .Z(n340) );
  ND2 U384 ( .A(n340), .B(waddr_ctrl_rdata[12]), .Z(n361) );
  AO7 U385 ( .A(n341), .B(n340), .C(n361), .Z(n352) );
  AO6 U386 ( .A(waddr_ctrl_rdata[11]), .B(n343), .C(n342), .Z(n351) );
  FA1A U387 ( .A(n346), .B(n345), .CI(n344), .CO(n350), .S(n334) );
  IVP U388 ( .A(n347), .Z(N46) );
  IVP U389 ( .A(waddr_ctrl_rdata[13]), .Z(n356) );
  AO4 U390 ( .A(n357), .B(n545), .C(n348), .D(n547), .Z(n349) );
  AO6 U391 ( .A(w_count[2]), .B(n363), .C(n349), .Z(n355) );
  FA1A U392 ( .A(n352), .B(n351), .CI(n350), .CO(n359), .S(n347) );
  IVP U393 ( .A(n353), .Z(N47) );
  FA1A U394 ( .A(n356), .B(n355), .CI(n354), .CO(n371), .S(n360) );
  NR2 U395 ( .A(n364), .B(n545), .Z(n368) );
  NR2 U396 ( .A(n357), .B(n547), .Z(n367) );
  IVP U397 ( .A(n358), .Z(n370) );
  FA1A U398 ( .A(n361), .B(n360), .CI(n359), .CO(n369), .S(n353) );
  IVP U399 ( .A(n362), .Z(N48) );
  AN3 U400 ( .A(w_count[4]), .B(n363), .C(waddr_ctrl_rdata[15]), .Z(n418) );
  NR2 U401 ( .A(n547), .B(n364), .Z(n365) );
  NR2 U402 ( .A(n365), .B(waddr_ctrl_rdata[15]), .Z(n366) );
  NR2 U403 ( .A(n418), .B(n366), .Z(n421) );
  FA1A U404 ( .A(waddr_ctrl_rdata[14]), .B(n368), .CI(n367), .CO(n420), .S(
        n358) );
  FA1A U405 ( .A(n371), .B(n370), .CI(n369), .CO(n372), .S(n362) );
  IVP U406 ( .A(n372), .Z(n419) );
  AN2P U407 ( .A(n414), .B(waddr_ctrl_rdata[17]), .Z(n416) );
  ND2 U408 ( .A(n416), .B(waddr_ctrl_rdata[18]), .Z(n411) );
  IVP U409 ( .A(waddr_ctrl_rdata[19]), .Z(n410) );
  NR2 U410 ( .A(n411), .B(n410), .Z(n409) );
  ND2 U411 ( .A(n409), .B(waddr_ctrl_rdata[20]), .Z(n406) );
  IVP U412 ( .A(waddr_ctrl_rdata[21]), .Z(n405) );
  NR2 U413 ( .A(n406), .B(n405), .Z(n404) );
  ND2 U414 ( .A(n404), .B(waddr_ctrl_rdata[22]), .Z(n401) );
  IVP U415 ( .A(waddr_ctrl_rdata[23]), .Z(n400) );
  NR2 U416 ( .A(n401), .B(n400), .Z(n399) );
  ND2 U417 ( .A(n399), .B(waddr_ctrl_rdata[24]), .Z(n396) );
  IVP U418 ( .A(waddr_ctrl_rdata[25]), .Z(n395) );
  NR2 U419 ( .A(n396), .B(n395), .Z(n394) );
  ND2 U420 ( .A(n394), .B(waddr_ctrl_rdata[26]), .Z(n391) );
  IVP U421 ( .A(waddr_ctrl_rdata[27]), .Z(n390) );
  NR2 U422 ( .A(n391), .B(n390), .Z(n389) );
  ND2 U423 ( .A(n389), .B(waddr_ctrl_rdata[28]), .Z(n386) );
  IVP U424 ( .A(waddr_ctrl_rdata[29]), .Z(n385) );
  NR2 U425 ( .A(n386), .B(n385), .Z(n384) );
  ND2 U426 ( .A(n384), .B(waddr_ctrl_rdata[30]), .Z(n381) );
  IVP U427 ( .A(waddr_ctrl_rdata[31]), .Z(n380) );
  NR2 U428 ( .A(n381), .B(n380), .Z(n379) );
  ND2 U429 ( .A(n379), .B(waddr_ctrl_rdata[32]), .Z(n376) );
  IVP U430 ( .A(waddr_ctrl_rdata[33]), .Z(n375) );
  NR2 U431 ( .A(n376), .B(n375), .Z(n374) );
  AN2P U432 ( .A(n374), .B(waddr_ctrl_rdata[34]), .Z(n436) );
  NR2 U433 ( .A(n374), .B(waddr_ctrl_rdata[34]), .Z(n373) );
  NR2 U434 ( .A(n436), .B(n373), .Z(N68) );
  AO6 U435 ( .A(n376), .B(n375), .C(n374), .Z(N67) );
  IVP U436 ( .A(n376), .Z(n378) );
  NR2 U437 ( .A(n379), .B(waddr_ctrl_rdata[32]), .Z(n377) );
  NR2 U438 ( .A(n378), .B(n377), .Z(N66) );
  AO6 U439 ( .A(n381), .B(n380), .C(n379), .Z(N65) );
  IVP U440 ( .A(n381), .Z(n383) );
  NR2 U441 ( .A(n384), .B(waddr_ctrl_rdata[30]), .Z(n382) );
  NR2 U442 ( .A(n383), .B(n382), .Z(N64) );
  AO6 U443 ( .A(n386), .B(n385), .C(n384), .Z(N63) );
  IVP U444 ( .A(n386), .Z(n388) );
  NR2 U445 ( .A(n389), .B(waddr_ctrl_rdata[28]), .Z(n387) );
  NR2 U446 ( .A(n388), .B(n387), .Z(N62) );
  AO6 U447 ( .A(n391), .B(n390), .C(n389), .Z(N61) );
  IVP U448 ( .A(n391), .Z(n393) );
  NR2 U449 ( .A(n394), .B(waddr_ctrl_rdata[26]), .Z(n392) );
  NR2 U450 ( .A(n393), .B(n392), .Z(N60) );
  AO6 U451 ( .A(n396), .B(n395), .C(n394), .Z(N59) );
  IVP U452 ( .A(n396), .Z(n398) );
  NR2 U453 ( .A(n399), .B(waddr_ctrl_rdata[24]), .Z(n397) );
  NR2 U454 ( .A(n398), .B(n397), .Z(N58) );
  AO6 U455 ( .A(n401), .B(n400), .C(n399), .Z(N57) );
  IVP U456 ( .A(n401), .Z(n403) );
  NR2 U457 ( .A(n404), .B(waddr_ctrl_rdata[22]), .Z(n402) );
  NR2 U458 ( .A(n403), .B(n402), .Z(N56) );
  AO6 U459 ( .A(n406), .B(n405), .C(n404), .Z(N55) );
  IVP U460 ( .A(n406), .Z(n408) );
  NR2 U461 ( .A(n409), .B(waddr_ctrl_rdata[20]), .Z(n407) );
  NR2 U462 ( .A(n408), .B(n407), .Z(N54) );
  AO6 U463 ( .A(n411), .B(n410), .C(n409), .Z(N53) );
  IVP U464 ( .A(n411), .Z(n413) );
  NR2 U465 ( .A(n416), .B(waddr_ctrl_rdata[18]), .Z(n412) );
  NR2 U466 ( .A(n413), .B(n412), .Z(N52) );
  NR2 U467 ( .A(n414), .B(waddr_ctrl_rdata[17]), .Z(n415) );
  NR2 U468 ( .A(n416), .B(n415), .Z(N51) );
  FA1A U469 ( .A(waddr_ctrl_rdata[16]), .B(n418), .CI(n417), .CO(n414), .S(N50) );
  FA1A U470 ( .A(n421), .B(n420), .CI(n419), .CO(n417), .S(N49) );
  AO6 U471 ( .A(n424), .B(n423), .C(n422), .Z(N43) );
  FA1A U472 ( .A(n427), .B(n426), .CI(n425), .CO(n283), .S(N41) );
  FA1A U473 ( .A(n430), .B(n429), .CI(n428), .CO(n427), .S(N40) );
  FA1A U474 ( .A(n432), .B(n431), .CI(n433), .CO(n429), .S(N39) );
  AO6 U475 ( .A(n435), .B(n434), .C(n433), .Z(N38) );
  EO U476 ( .A(waddr_ctrl_rdata[35]), .B(n436), .Z(N69) );
  AN3 U477 ( .A(r_count[4]), .B(n437), .C(raddr_ctrl_rdata[15]), .Z(n492) );
  NR2 U478 ( .A(n548), .B(n438), .Z(n439) );
  NR2 U479 ( .A(n439), .B(raddr_ctrl_rdata[15]), .Z(n440) );
  NR2 U480 ( .A(n492), .B(n440), .Z(n495) );
  FA1A U481 ( .A(raddr_ctrl_rdata[14]), .B(n442), .CI(n441), .CO(n494), .S(
        n252) );
  FA1A U482 ( .A(n445), .B(n444), .CI(n443), .CO(n446), .S(n256) );
  IVP U483 ( .A(n446), .Z(n493) );
  AN2P U484 ( .A(n488), .B(raddr_ctrl_rdata[17]), .Z(n490) );
  ND2 U485 ( .A(n490), .B(raddr_ctrl_rdata[18]), .Z(n485) );
  IVP U486 ( .A(raddr_ctrl_rdata[19]), .Z(n484) );
  NR2 U487 ( .A(n485), .B(n484), .Z(n483) );
  ND2 U488 ( .A(n483), .B(raddr_ctrl_rdata[20]), .Z(n480) );
  IVP U489 ( .A(raddr_ctrl_rdata[21]), .Z(n479) );
  NR2 U490 ( .A(n480), .B(n479), .Z(n478) );
  ND2 U491 ( .A(n478), .B(raddr_ctrl_rdata[22]), .Z(n475) );
  IVP U492 ( .A(raddr_ctrl_rdata[23]), .Z(n474) );
  NR2 U493 ( .A(n475), .B(n474), .Z(n473) );
  ND2 U494 ( .A(n473), .B(raddr_ctrl_rdata[24]), .Z(n470) );
  IVP U495 ( .A(raddr_ctrl_rdata[25]), .Z(n469) );
  NR2 U496 ( .A(n470), .B(n469), .Z(n468) );
  ND2 U497 ( .A(n468), .B(raddr_ctrl_rdata[26]), .Z(n465) );
  IVP U498 ( .A(raddr_ctrl_rdata[27]), .Z(n464) );
  NR2 U499 ( .A(n465), .B(n464), .Z(n463) );
  ND2 U500 ( .A(n463), .B(raddr_ctrl_rdata[28]), .Z(n460) );
  IVP U501 ( .A(raddr_ctrl_rdata[29]), .Z(n459) );
  NR2 U502 ( .A(n460), .B(n459), .Z(n458) );
  ND2 U503 ( .A(n458), .B(raddr_ctrl_rdata[30]), .Z(n455) );
  IVP U504 ( .A(raddr_ctrl_rdata[31]), .Z(n454) );
  NR2 U505 ( .A(n455), .B(n454), .Z(n453) );
  ND2 U506 ( .A(n453), .B(raddr_ctrl_rdata[32]), .Z(n450) );
  IVP U507 ( .A(raddr_ctrl_rdata[33]), .Z(n449) );
  NR2 U508 ( .A(n450), .B(n449), .Z(n448) );
  AN2P U509 ( .A(n448), .B(raddr_ctrl_rdata[34]), .Z(n510) );
  NR2 U510 ( .A(n448), .B(raddr_ctrl_rdata[34]), .Z(n447) );
  NR2 U511 ( .A(n510), .B(n447), .Z(N153) );
  AO6 U512 ( .A(n450), .B(n449), .C(n448), .Z(N152) );
  IVP U513 ( .A(n450), .Z(n452) );
  NR2 U514 ( .A(n453), .B(raddr_ctrl_rdata[32]), .Z(n451) );
  NR2 U515 ( .A(n452), .B(n451), .Z(N151) );
  AO6 U516 ( .A(n455), .B(n454), .C(n453), .Z(N150) );
  IVP U517 ( .A(n455), .Z(n457) );
  NR2 U518 ( .A(n458), .B(raddr_ctrl_rdata[30]), .Z(n456) );
  NR2 U519 ( .A(n457), .B(n456), .Z(N149) );
  AO6 U520 ( .A(n460), .B(n459), .C(n458), .Z(N148) );
  IVP U521 ( .A(n460), .Z(n462) );
  NR2 U522 ( .A(n463), .B(raddr_ctrl_rdata[28]), .Z(n461) );
  NR2 U523 ( .A(n462), .B(n461), .Z(N147) );
  AO6 U524 ( .A(n465), .B(n464), .C(n463), .Z(N146) );
  IVP U525 ( .A(n465), .Z(n467) );
  NR2 U526 ( .A(n468), .B(raddr_ctrl_rdata[26]), .Z(n466) );
  NR2 U527 ( .A(n467), .B(n466), .Z(N145) );
  AO6 U528 ( .A(n470), .B(n469), .C(n468), .Z(N144) );
  IVP U529 ( .A(n470), .Z(n472) );
  NR2 U530 ( .A(n473), .B(raddr_ctrl_rdata[24]), .Z(n471) );
  NR2 U531 ( .A(n472), .B(n471), .Z(N143) );
  AO6 U532 ( .A(n475), .B(n474), .C(n473), .Z(N142) );
  IVP U533 ( .A(n475), .Z(n477) );
  NR2 U534 ( .A(n478), .B(raddr_ctrl_rdata[22]), .Z(n476) );
  NR2 U535 ( .A(n477), .B(n476), .Z(N141) );
  AO6 U536 ( .A(n480), .B(n479), .C(n478), .Z(N140) );
  IVP U537 ( .A(n480), .Z(n482) );
  NR2 U538 ( .A(n483), .B(raddr_ctrl_rdata[20]), .Z(n481) );
  NR2 U539 ( .A(n482), .B(n481), .Z(N139) );
  AO6 U540 ( .A(n485), .B(n484), .C(n483), .Z(N138) );
  IVP U541 ( .A(n485), .Z(n487) );
  NR2 U542 ( .A(n490), .B(raddr_ctrl_rdata[18]), .Z(n486) );
  NR2 U543 ( .A(n487), .B(n486), .Z(N137) );
  NR2 U544 ( .A(n488), .B(raddr_ctrl_rdata[17]), .Z(n489) );
  NR2 U545 ( .A(n490), .B(n489), .Z(N136) );
  FA1A U546 ( .A(raddr_ctrl_rdata[16]), .B(n492), .CI(n491), .CO(n488), .S(
        N135) );
  FA1A U547 ( .A(n495), .B(n494), .CI(n493), .CO(n491), .S(N134) );
  AO6 U548 ( .A(n498), .B(n497), .C(n496), .Z(N128) );
  FA1A U549 ( .A(n501), .B(n500), .CI(n499), .CO(n176), .S(N126) );
  FA1A U550 ( .A(n504), .B(n503), .CI(n502), .CO(n501), .S(N125) );
  FA1A U551 ( .A(n506), .B(n505), .CI(n507), .CO(n503), .S(N124) );
  AO6 U552 ( .A(n509), .B(n508), .C(n507), .Z(N123) );
  EO U553 ( .A(raddr_ctrl_rdata[35]), .B(n510), .Z(N154) );
  IVP U554 ( .A(n184), .Z(n511) );
  ND2 U555 ( .A(n511), .B(waddr_calc_progress), .Z(n512) );
  ND2 U556 ( .A(n526), .B(n512), .Z(N91) );
  ND2 U557 ( .A(n184), .B(waddr_fifo_pop), .Z(n513) );
  ND2 U558 ( .A(n526), .B(n513), .Z(n522) );
  AO2 U559 ( .A(w_count[0]), .B(n522), .C(n526), .D(n549), .Z(N85) );
  ND2 U560 ( .A(N84), .B(n543), .Z(n516) );
  IVP U561 ( .A(n522), .Z(n515) );
  NR2 U562 ( .A(w_count[0]), .B(n526), .Z(n514) );
  NR2 U563 ( .A(n515), .B(n514), .Z(n518) );
  AO4 U564 ( .A(n549), .B(n516), .C(n518), .D(n543), .Z(N86) );
  NR2 U565 ( .A(n543), .B(n549), .Z(n519) );
  AO2 U566 ( .A(w_count[2]), .B(n543), .C(n519), .D(n551), .Z(n517) );
  AO4 U567 ( .A(n518), .B(n551), .C(n526), .D(n517), .Z(N87) );
  ND2 U568 ( .A(w_count[2]), .B(n519), .Z(n520) );
  NR2 U569 ( .A(n545), .B(n520), .Z(n524) );
  ND2 U570 ( .A(n545), .B(n520), .Z(n521) );
  ND2 U571 ( .A(N84), .B(n521), .Z(n523) );
  AO4 U572 ( .A(n524), .B(n523), .C(n545), .D(n522), .Z(N88) );
  EO1 U573 ( .A(n524), .B(n547), .C(n547), .D(n524), .Z(n525) );
  AO4 U574 ( .A(waddr_fifo_pop), .B(n547), .C(n526), .D(n525), .Z(N89) );
  ND2 U575 ( .A(w_count[2]), .B(n168), .Z(n169) );
  ND2 U576 ( .A(w_count[3]), .B(n172), .Z(n170) );
  NR2 U577 ( .A(w_count[2]), .B(n168), .Z(n171) );
  ND2 U578 ( .A(w_count[0]), .B(n166), .Z(n167) );
  IVP U579 ( .A(n163), .Z(n527) );
  ND2 U580 ( .A(n527), .B(raddr_calc_progress), .Z(n528) );
  ND2 U581 ( .A(n542), .B(n528), .Z(N176) );
  ND2 U582 ( .A(n163), .B(raddr_fifo_pop), .Z(n529) );
  ND2 U583 ( .A(n542), .B(n529), .Z(n538) );
  AO2 U584 ( .A(r_count[0]), .B(n538), .C(n542), .D(n550), .Z(N170) );
  ND2 U585 ( .A(N169), .B(n544), .Z(n532) );
  IVP U586 ( .A(n538), .Z(n531) );
  NR2 U587 ( .A(r_count[0]), .B(n542), .Z(n530) );
  NR2 U588 ( .A(n531), .B(n530), .Z(n534) );
  AO4 U589 ( .A(n550), .B(n532), .C(n534), .D(n544), .Z(N171) );
  NR2 U590 ( .A(n544), .B(n550), .Z(n535) );
  AO2 U591 ( .A(r_count[2]), .B(n544), .C(n535), .D(n552), .Z(n533) );
  AO4 U592 ( .A(n534), .B(n552), .C(n542), .D(n533), .Z(N172) );
  ND2 U593 ( .A(r_count[2]), .B(n535), .Z(n536) );
  NR2 U594 ( .A(n546), .B(n536), .Z(n540) );
  ND2 U595 ( .A(n546), .B(n536), .Z(n537) );
  ND2 U596 ( .A(N169), .B(n537), .Z(n539) );
  AO4 U597 ( .A(n540), .B(n539), .C(n546), .D(n538), .Z(N173) );
  EO1 U598 ( .A(n540), .B(n548), .C(n548), .D(n540), .Z(n541) );
  AO4 U599 ( .A(raddr_fifo_pop), .B(n548), .C(n542), .D(n541), .Z(N174) );
  ND2 U600 ( .A(r_count[2]), .B(n147), .Z(n148) );
  ND2 U601 ( .A(r_count[3]), .B(n151), .Z(n149) );
  NR2 U602 ( .A(r_count[2]), .B(n147), .Z(n150) );
  ND2 U603 ( .A(r_count[0]), .B(n145), .Z(n146) );
endmodule


module apb_csr ( presetn, pclk, psel, penable, pwrite, paddr, pwdata, prdata, 
        pready, pslverr, use_mwerr_resp, wr_rd_ratio );
  input [31:0] paddr;
  input [31:0] pwdata;
  output [31:0] prdata;
  output [2:0] wr_rd_ratio;
  input presetn, pclk, psel, penable, pwrite;
  output pready, pslverr, use_mwerr_resp;
  wire   \next_state[1] , N23, n87, n88, n89, n90, n91, n92, n93, n94, n95,
         n96, n97, n98, n99, n100, n101, n102, n103, n104, n105, n106, n107,
         n108, n109, n110, n111, n112, n113, n114, n115, n116, n117, n118,
         n120, n1, n2, n3, n4, n5, n6, n7, n8, n9, n10, n11, n12, n13, n14,
         n15, n16, n17, n18, n19, n20, n21, n22, n23, n24, n25, n26, n27, n28,
         n29, n30, n31, n32, n33, n34, n35, n36, n37, n38, n39, n40, n41, n42,
         n43, n44, n45, n46, n47, n48, n49, n50, n51, n52, n53, n54, n55, n56,
         n57, n58, n59, n60, n61, n62, n63, n64, n65, n66, n67, n68, n69, n70,
         n71, n72, n73, n74, n75, n76, n77, n78, n79, n80, n81, n82, n83, n84,
         n85, n86;
  wire   [1:0] state;
  wire   [30:3] csr;
  tri   presetn;
  tri   pclk;
  assign pslverr = N23;

  FD2 \state_reg[0]  ( .D(n120), .CP(pclk), .CD(presetn), .Q(state[0]) );
  FD2 \state_reg[1]  ( .D(\next_state[1] ), .CP(pclk), .CD(presetn), .Q(
        state[1]), .QN(n86) );
  FD2 \csr_reg[31]  ( .D(n118), .CP(pclk), .CD(presetn), .Q(use_mwerr_resp) );
  FD2 \csr_reg[30]  ( .D(n117), .CP(pclk), .CD(presetn), .Q(csr[30]) );
  FD2 \csr_reg[29]  ( .D(n116), .CP(pclk), .CD(presetn), .Q(csr[29]) );
  FD2 \csr_reg[28]  ( .D(n115), .CP(pclk), .CD(presetn), .Q(csr[28]) );
  FD2 \csr_reg[27]  ( .D(n114), .CP(pclk), .CD(presetn), .Q(csr[27]) );
  FD2 \csr_reg[26]  ( .D(n113), .CP(pclk), .CD(presetn), .Q(csr[26]) );
  FD2 \csr_reg[25]  ( .D(n112), .CP(pclk), .CD(presetn), .Q(csr[25]) );
  FD2 \csr_reg[24]  ( .D(n111), .CP(pclk), .CD(presetn), .Q(csr[24]) );
  FD2 \csr_reg[23]  ( .D(n110), .CP(pclk), .CD(presetn), .Q(csr[23]) );
  FD2 \csr_reg[22]  ( .D(n109), .CP(pclk), .CD(presetn), .Q(csr[22]) );
  FD2 \csr_reg[21]  ( .D(n108), .CP(pclk), .CD(presetn), .Q(csr[21]) );
  FD2 \csr_reg[20]  ( .D(n107), .CP(pclk), .CD(presetn), .Q(csr[20]) );
  FD2 \csr_reg[19]  ( .D(n106), .CP(pclk), .CD(presetn), .Q(csr[19]) );
  FD2 \csr_reg[18]  ( .D(n105), .CP(pclk), .CD(presetn), .Q(csr[18]) );
  FD2 \csr_reg[17]  ( .D(n104), .CP(pclk), .CD(presetn), .Q(csr[17]) );
  FD2 \csr_reg[16]  ( .D(n103), .CP(pclk), .CD(presetn), .Q(csr[16]) );
  FD2 \csr_reg[15]  ( .D(n102), .CP(pclk), .CD(presetn), .Q(csr[15]) );
  FD2 \csr_reg[14]  ( .D(n101), .CP(pclk), .CD(presetn), .Q(csr[14]) );
  FD2 \csr_reg[13]  ( .D(n100), .CP(pclk), .CD(presetn), .Q(csr[13]) );
  FD2 \csr_reg[12]  ( .D(n99), .CP(pclk), .CD(presetn), .Q(csr[12]) );
  FD2 \csr_reg[11]  ( .D(n98), .CP(pclk), .CD(presetn), .Q(csr[11]) );
  FD2 \csr_reg[10]  ( .D(n97), .CP(pclk), .CD(presetn), .Q(csr[10]) );
  FD2 \csr_reg[9]  ( .D(n96), .CP(pclk), .CD(presetn), .Q(csr[9]) );
  FD2 \csr_reg[8]  ( .D(n95), .CP(pclk), .CD(presetn), .Q(csr[8]) );
  FD2 \csr_reg[7]  ( .D(n94), .CP(pclk), .CD(presetn), .Q(csr[7]) );
  FD2 \csr_reg[6]  ( .D(n93), .CP(pclk), .CD(presetn), .Q(csr[6]) );
  FD2 \csr_reg[5]  ( .D(n92), .CP(pclk), .CD(presetn), .Q(csr[5]) );
  FD2 \csr_reg[4]  ( .D(n91), .CP(pclk), .CD(presetn), .Q(csr[4]) );
  FD2 \csr_reg[3]  ( .D(n90), .CP(pclk), .CD(presetn), .Q(csr[3]) );
  FD2 \csr_reg[2]  ( .D(n89), .CP(pclk), .CD(presetn), .Q(wr_rd_ratio[2]) );
  FD2 \csr_reg[1]  ( .D(n88), .CP(pclk), .CD(presetn), .Q(wr_rd_ratio[1]) );
  FD2 \csr_reg[0]  ( .D(n87), .CP(pclk), .CD(presetn), .Q(wr_rd_ratio[0]) );
  NR2 U3 ( .A(state[0]), .B(n86), .Z(pready) );
  NR4 U4 ( .A(paddr[4]), .B(paddr[20]), .C(paddr[21]), .D(paddr[22]), .Z(n5)
         );
  NR4 U5 ( .A(paddr[0]), .B(paddr[1]), .C(paddr[2]), .D(paddr[3]), .Z(n4) );
  ND3 U6 ( .A(paddr[15]), .B(paddr[30]), .C(paddr[13]), .Z(n1) );
  NR2 U7 ( .A(paddr[9]), .B(n1), .Z(n3) );
  NR4 U8 ( .A(paddr[5]), .B(paddr[6]), .C(paddr[7]), .D(paddr[8]), .Z(n2) );
  ND4 U9 ( .A(n5), .B(n4), .C(n3), .D(n2), .Z(n11) );
  NR4 U10 ( .A(paddr[16]), .B(paddr[17]), .C(paddr[18]), .D(paddr[19]), .Z(n9)
         );
  NR4 U11 ( .A(paddr[28]), .B(paddr[29]), .C(paddr[31]), .D(paddr[14]), .Z(n8)
         );
  NR4 U12 ( .A(paddr[27]), .B(paddr[10]), .C(paddr[11]), .D(paddr[12]), .Z(n7)
         );
  NR4 U13 ( .A(paddr[23]), .B(paddr[24]), .C(paddr[25]), .D(paddr[26]), .Z(n6)
         );
  ND4 U14 ( .A(n9), .B(n8), .C(n7), .D(n6), .Z(n10) );
  NR2 U15 ( .A(n11), .B(n10), .Z(n13) );
  IVP U16 ( .A(pready), .Z(n12) );
  NR2 U17 ( .A(n13), .B(n12), .Z(N23) );
  AN4P U18 ( .A(state[0]), .B(penable), .C(psel), .D(n86), .Z(\next_state[1] )
         );
  ND2 U19 ( .A(n13), .B(pready), .Z(n19) );
  NR2 U20 ( .A(n19), .B(pwrite), .Z(n14) );
  AN2P U21 ( .A(wr_rd_ratio[0]), .B(n14), .Z(prdata[0]) );
  AN2P U22 ( .A(wr_rd_ratio[1]), .B(n14), .Z(prdata[1]) );
  AN2P U23 ( .A(wr_rd_ratio[2]), .B(n14), .Z(prdata[2]) );
  AN2P U24 ( .A(csr[3]), .B(n14), .Z(prdata[3]) );
  AN2P U25 ( .A(csr[4]), .B(n14), .Z(prdata[4]) );
  AN2P U26 ( .A(csr[5]), .B(n14), .Z(prdata[5]) );
  AN2P U27 ( .A(csr[6]), .B(n14), .Z(prdata[6]) );
  AN2P U28 ( .A(csr[7]), .B(n14), .Z(prdata[7]) );
  AN2P U29 ( .A(csr[8]), .B(n14), .Z(prdata[8]) );
  AN2P U30 ( .A(csr[9]), .B(n14), .Z(prdata[9]) );
  AN2P U31 ( .A(csr[10]), .B(n14), .Z(prdata[10]) );
  AN2P U32 ( .A(csr[11]), .B(n14), .Z(prdata[11]) );
  AN2P U33 ( .A(csr[12]), .B(n14), .Z(prdata[12]) );
  AN2P U34 ( .A(csr[13]), .B(n14), .Z(prdata[13]) );
  AN2P U35 ( .A(csr[14]), .B(n14), .Z(prdata[14]) );
  AN2P U36 ( .A(csr[15]), .B(n14), .Z(prdata[15]) );
  AN2P U37 ( .A(csr[16]), .B(n14), .Z(prdata[16]) );
  AN2P U38 ( .A(csr[17]), .B(n14), .Z(prdata[17]) );
  AN2P U39 ( .A(csr[18]), .B(n14), .Z(prdata[18]) );
  AN2P U40 ( .A(csr[19]), .B(n14), .Z(prdata[19]) );
  AN2P U41 ( .A(csr[20]), .B(n14), .Z(prdata[20]) );
  AN2P U42 ( .A(csr[21]), .B(n14), .Z(prdata[21]) );
  AN2P U43 ( .A(csr[22]), .B(n14), .Z(prdata[22]) );
  AN2P U44 ( .A(csr[23]), .B(n14), .Z(prdata[23]) );
  AN2P U45 ( .A(csr[24]), .B(n14), .Z(prdata[24]) );
  AN2P U46 ( .A(csr[25]), .B(n14), .Z(prdata[25]) );
  AN2P U47 ( .A(csr[26]), .B(n14), .Z(prdata[26]) );
  AN2P U48 ( .A(csr[27]), .B(n14), .Z(prdata[27]) );
  AN2P U49 ( .A(csr[28]), .B(n14), .Z(prdata[28]) );
  AN2P U50 ( .A(csr[29]), .B(n14), .Z(prdata[29]) );
  AN2P U51 ( .A(csr[30]), .B(n14), .Z(prdata[30]) );
  AN2P U52 ( .A(use_mwerr_resp), .B(n14), .Z(prdata[31]) );
  IVP U53 ( .A(psel), .Z(n17) );
  NR2 U54 ( .A(penable), .B(state[1]), .Z(n15) );
  NR2 U55 ( .A(pready), .B(n15), .Z(n16) );
  NR2 U56 ( .A(n17), .B(n16), .Z(n120) );
  IVP U57 ( .A(pwrite), .Z(n18) );
  NR2 U58 ( .A(n19), .B(n18), .Z(n83) );
  IVP U59 ( .A(n83), .Z(n42) );
  ND2 U60 ( .A(use_mwerr_resp), .B(n42), .Z(n21) );
  ND2 U61 ( .A(n83), .B(pwdata[31]), .Z(n20) );
  ND2 U62 ( .A(n21), .B(n20), .Z(n118) );
  ND2 U63 ( .A(csr[30]), .B(n42), .Z(n23) );
  ND2 U64 ( .A(n83), .B(pwdata[30]), .Z(n22) );
  ND2 U65 ( .A(n23), .B(n22), .Z(n117) );
  ND2 U66 ( .A(csr[29]), .B(n42), .Z(n25) );
  ND2 U67 ( .A(n83), .B(pwdata[29]), .Z(n24) );
  ND2 U68 ( .A(n25), .B(n24), .Z(n116) );
  ND2 U69 ( .A(csr[28]), .B(n42), .Z(n27) );
  ND2 U70 ( .A(n83), .B(pwdata[28]), .Z(n26) );
  ND2 U71 ( .A(n27), .B(n26), .Z(n115) );
  ND2 U72 ( .A(csr[27]), .B(n42), .Z(n29) );
  ND2 U73 ( .A(n83), .B(pwdata[27]), .Z(n28) );
  ND2 U74 ( .A(n29), .B(n28), .Z(n114) );
  ND2 U75 ( .A(csr[26]), .B(n42), .Z(n31) );
  ND2 U76 ( .A(n83), .B(pwdata[26]), .Z(n30) );
  ND2 U77 ( .A(n31), .B(n30), .Z(n113) );
  ND2 U78 ( .A(csr[25]), .B(n42), .Z(n33) );
  ND2 U79 ( .A(n83), .B(pwdata[25]), .Z(n32) );
  ND2 U80 ( .A(n33), .B(n32), .Z(n112) );
  ND2 U81 ( .A(csr[24]), .B(n42), .Z(n35) );
  ND2 U82 ( .A(n83), .B(pwdata[24]), .Z(n34) );
  ND2 U83 ( .A(n35), .B(n34), .Z(n111) );
  ND2 U84 ( .A(csr[23]), .B(n42), .Z(n37) );
  ND2 U85 ( .A(n83), .B(pwdata[23]), .Z(n36) );
  ND2 U86 ( .A(n37), .B(n36), .Z(n110) );
  ND2 U87 ( .A(csr[22]), .B(n42), .Z(n39) );
  ND2 U88 ( .A(n83), .B(pwdata[22]), .Z(n38) );
  ND2 U89 ( .A(n39), .B(n38), .Z(n109) );
  ND2 U90 ( .A(csr[21]), .B(n42), .Z(n41) );
  ND2 U91 ( .A(n83), .B(pwdata[21]), .Z(n40) );
  ND2 U92 ( .A(n41), .B(n40), .Z(n108) );
  ND2 U93 ( .A(csr[20]), .B(n42), .Z(n44) );
  ND2 U94 ( .A(n83), .B(pwdata[20]), .Z(n43) );
  ND2 U95 ( .A(n44), .B(n43), .Z(n107) );
  ND2 U96 ( .A(csr[19]), .B(n42), .Z(n46) );
  ND2 U97 ( .A(n83), .B(pwdata[19]), .Z(n45) );
  ND2 U98 ( .A(n46), .B(n45), .Z(n106) );
  ND2 U99 ( .A(csr[18]), .B(n42), .Z(n48) );
  ND2 U100 ( .A(n83), .B(pwdata[18]), .Z(n47) );
  ND2 U101 ( .A(n48), .B(n47), .Z(n105) );
  ND2 U102 ( .A(csr[17]), .B(n42), .Z(n50) );
  ND2 U103 ( .A(n83), .B(pwdata[17]), .Z(n49) );
  ND2 U104 ( .A(n50), .B(n49), .Z(n104) );
  ND2 U105 ( .A(csr[16]), .B(n42), .Z(n52) );
  ND2 U106 ( .A(n83), .B(pwdata[16]), .Z(n51) );
  ND2 U107 ( .A(n52), .B(n51), .Z(n103) );
  ND2 U108 ( .A(csr[15]), .B(n42), .Z(n54) );
  ND2 U109 ( .A(n83), .B(pwdata[15]), .Z(n53) );
  ND2 U110 ( .A(n54), .B(n53), .Z(n102) );
  ND2 U111 ( .A(csr[14]), .B(n42), .Z(n56) );
  ND2 U112 ( .A(n83), .B(pwdata[14]), .Z(n55) );
  ND2 U113 ( .A(n56), .B(n55), .Z(n101) );
  ND2 U114 ( .A(csr[13]), .B(n42), .Z(n58) );
  ND2 U115 ( .A(n83), .B(pwdata[13]), .Z(n57) );
  ND2 U116 ( .A(n58), .B(n57), .Z(n100) );
  ND2 U117 ( .A(csr[12]), .B(n42), .Z(n60) );
  ND2 U118 ( .A(n83), .B(pwdata[12]), .Z(n59) );
  ND2 U119 ( .A(n60), .B(n59), .Z(n99) );
  ND2 U120 ( .A(csr[11]), .B(n42), .Z(n62) );
  ND2 U121 ( .A(n83), .B(pwdata[11]), .Z(n61) );
  ND2 U122 ( .A(n62), .B(n61), .Z(n98) );
  ND2 U123 ( .A(csr[10]), .B(n42), .Z(n64) );
  ND2 U124 ( .A(n83), .B(pwdata[10]), .Z(n63) );
  ND2 U125 ( .A(n64), .B(n63), .Z(n97) );
  ND2 U126 ( .A(csr[9]), .B(n42), .Z(n66) );
  ND2 U127 ( .A(n83), .B(pwdata[9]), .Z(n65) );
  ND2 U128 ( .A(n66), .B(n65), .Z(n96) );
  ND2 U129 ( .A(csr[8]), .B(n42), .Z(n68) );
  ND2 U130 ( .A(n83), .B(pwdata[8]), .Z(n67) );
  ND2 U131 ( .A(n68), .B(n67), .Z(n95) );
  ND2 U132 ( .A(csr[7]), .B(n42), .Z(n70) );
  ND2 U133 ( .A(n83), .B(pwdata[7]), .Z(n69) );
  ND2 U134 ( .A(n70), .B(n69), .Z(n94) );
  ND2 U135 ( .A(csr[6]), .B(n42), .Z(n72) );
  ND2 U136 ( .A(n83), .B(pwdata[6]), .Z(n71) );
  ND2 U137 ( .A(n72), .B(n71), .Z(n93) );
  ND2 U138 ( .A(csr[5]), .B(n42), .Z(n74) );
  ND2 U139 ( .A(n83), .B(pwdata[5]), .Z(n73) );
  ND2 U140 ( .A(n74), .B(n73), .Z(n92) );
  ND2 U141 ( .A(csr[4]), .B(n42), .Z(n76) );
  ND2 U142 ( .A(n83), .B(pwdata[4]), .Z(n75) );
  ND2 U143 ( .A(n76), .B(n75), .Z(n91) );
  ND2 U144 ( .A(csr[3]), .B(n42), .Z(n78) );
  ND2 U145 ( .A(n83), .B(pwdata[3]), .Z(n77) );
  ND2 U146 ( .A(n78), .B(n77), .Z(n90) );
  ND2 U147 ( .A(wr_rd_ratio[2]), .B(n42), .Z(n80) );
  ND2 U148 ( .A(n83), .B(pwdata[2]), .Z(n79) );
  ND2 U149 ( .A(n80), .B(n79), .Z(n89) );
  ND2 U150 ( .A(wr_rd_ratio[1]), .B(n42), .Z(n82) );
  ND2 U151 ( .A(n83), .B(pwdata[1]), .Z(n81) );
  ND2 U152 ( .A(n82), .B(n81), .Z(n88) );
  ND2 U153 ( .A(wr_rd_ratio[0]), .B(n42), .Z(n85) );
  ND2 U154 ( .A(n83), .B(pwdata[0]), .Z(n84) );
  ND2 U155 ( .A(n85), .B(n84), .Z(n87) );
endmodule


module sync_2dff_1 ( clk, rstn, d, q );
  input [0:0] d;
  output [0:0] q;
  input clk, rstn;
  wire   \q1[0] ;
  tri   clk;
  tri   rstn;

  FD2 \q1_reg[0]  ( .D(d[0]), .CP(clk), .CD(rstn), .Q(\q1[0] ) );
  FD2 \q_reg[0]  ( .D(\q1[0] ), .CP(clk), .CD(rstn), .Q(q[0]) );
endmodule


module sync_2dff_0 ( clk, rstn, d, q );
  input [0:0] d;
  output [0:0] q;
  input clk, rstn;
  wire   \q1[0] ;
  tri   clk;
  tri   rstn;

  FD2 \q1_reg[0]  ( .D(d[0]), .CP(clk), .CD(rstn), .Q(\q1[0] ) );
  FD2 \q_reg[0]  ( .D(\q1[0] ), .CP(clk), .CD(rstn), .Q(q[0]) );
endmodule


module arbiter ( clk, rstn, wr_avail, ra_avail, rd_avail, wr, rd, ratio, wr_en, 
        rd_en );
  input [2:0] ratio;
  input clk, rstn, wr_avail, ra_avail, rd_avail, wr, rd;
  output wr_en, rd_en;
  wire   wr_temp1, rd_temp1, rd_temp, wr_temp, n70, n71, n72, n74, n75, n1, n2,
         n3, n4, n5, n6, n7, n8, n9, n10, n11, n12, n13, n14, n15, n16, n17,
         n18, n19, n20, n21, n22, n23, n24, n25, n26, n27, n28, n29, n30, n31,
         n32, n33, n34, n35, n36, n37, n38, n39, n40, n41, n42, n44, n45, n46,
         n47, n48, n49, n50, n51, n52, n53, n54, n55, n56, n57, n58, n59, n60,
         n61, n62;
  wire   [2:0] state;
  wire   [2:0] nstate;
  wire   [2:0] ratio_r;
  wire   [2:0] cmd_cnt;
  tri   clk;
  tri   rstn;
  tri   rd;
  tri   wr_en;
  tri   rd_en;

  sync_2dff_1 rd_temp_dut ( .clk(clk), .rstn(rstn), .d(rd_temp), .q(rd_temp1)
         );
  sync_2dff_0 wr_temp_dut ( .clk(clk), .rstn(rstn), .d(wr_temp), .q(wr_temp1)
         );
  FD2 \cmd_cnt_reg[0]  ( .D(n75), .CP(clk), .CD(rstn), .Q(cmd_cnt[0]), .QN(n58) );
  FD2 \state_reg[1]  ( .D(nstate[1]), .CP(clk), .CD(rstn), .Q(state[1]), .QN(
        n61) );
  FD2 \state_reg[2]  ( .D(nstate[2]), .CP(clk), .CD(rstn), .Q(state[2]), .QN(
        n59) );
  FD2 \state_reg[0]  ( .D(nstate[0]), .CP(clk), .CD(rstn), .Q(state[0]), .QN(
        n57) );
  FD2 \cmd_cnt_reg[1]  ( .D(n74), .CP(clk), .CD(rstn), .Q(cmd_cnt[1]), .QN(n60) );
  FD2 \ratio_r_reg[2]  ( .D(n72), .CP(clk), .CD(rstn), .Q(ratio_r[2]), .QN(n62) );
  FD2 \ratio_r_reg[0]  ( .D(n71), .CP(clk), .CD(rstn), .Q(ratio_r[0]) );
  FD2 \ratio_r_reg[1]  ( .D(n70), .CP(clk), .CD(rstn), .Q(ratio_r[1]), .QN(n56) );
  ND2 U3 ( .A(ra_avail), .B(rd_avail), .Z(n5) );
  IVP U4 ( .A(n5), .Z(n2) );
  ND2 U5 ( .A(wr_avail), .B(n2), .Z(n6) );
  NR2 U6 ( .A(ratio_r[2]), .B(n6), .Z(n15) );
  ND2 U7 ( .A(n56), .B(n15), .Z(n4) );
  ND2 U8 ( .A(n57), .B(n61), .Z(n20) );
  NR2 U9 ( .A(state[2]), .B(n20), .Z(n55) );
  IVP U10 ( .A(n55), .Z(n51) );
  NR2 U11 ( .A(wr_avail), .B(n5), .Z(n23) );
  NR2 U12 ( .A(n15), .B(n23), .Z(n24) );
  NR2 U13 ( .A(n51), .B(n24), .Z(n29) );
  NR4 U14 ( .A(wr), .B(rd), .C(rd_temp1), .D(wr_temp1), .Z(n1) );
  NR2 U15 ( .A(n1), .B(n57), .Z(n17) );
  ND2 U16 ( .A(n17), .B(n59), .Z(n35) );
  NR2 U17 ( .A(state[1]), .B(n35), .Z(n26) );
  AO2 U18 ( .A(n4), .B(n29), .C(n2), .D(n26), .Z(n3) );
  IVA U19 ( .A(n3), .Z(rd_en) );
  NR2 U20 ( .A(n51), .B(n4), .Z(rd_temp) );
  ND2 U21 ( .A(wr_avail), .B(n5), .Z(n40) );
  IVP U22 ( .A(n6), .Z(n9) );
  ND2 U23 ( .A(ratio_r[2]), .B(n9), .Z(n34) );
  NR2 U24 ( .A(n51), .B(n34), .Z(n8) );
  NR2 U25 ( .A(n61), .B(n35), .Z(n33) );
  AO2 U26 ( .A(ratio_r[1]), .B(n8), .C(wr_avail), .D(n33), .Z(n7) );
  AO7 U27 ( .A(n40), .B(n51), .C(n7), .Z(wr_en) );
  IVP U28 ( .A(n8), .Z(n38) );
  NR2 U29 ( .A(ratio_r[1]), .B(n38), .Z(wr_temp) );
  ND2 U30 ( .A(n9), .B(n56), .Z(n36) );
  ND2 U31 ( .A(n17), .B(n36), .Z(n10) );
  ND2 U32 ( .A(n20), .B(n10), .Z(n11) );
  AO2 U33 ( .A(state[2]), .B(n20), .C(n11), .D(n59), .Z(nstate[0]) );
  AO2 U34 ( .A(ratio_r[1]), .B(cmd_cnt[1]), .C(n60), .D(n56), .Z(n13) );
  NR2 U35 ( .A(ratio_r[0]), .B(n58), .Z(n12) );
  AO1P U36 ( .A(ratio_r[0]), .B(n58), .C(n13), .D(n12), .Z(n21) );
  ND2 U37 ( .A(n21), .B(n15), .Z(n14) );
  NR2 U38 ( .A(state[0]), .B(n14), .Z(n19) );
  ND2 U39 ( .A(n15), .B(n36), .Z(n16) );
  AO2 U40 ( .A(n17), .B(n16), .C(n57), .D(n40), .Z(n18) );
  AO2 U41 ( .A(ratio_r[1]), .B(n19), .C(state[1]), .D(n18), .Z(n32) );
  NR2 U42 ( .A(n59), .B(n20), .Z(n28) );
  IVP U43 ( .A(n21), .Z(n45) );
  NR2 U44 ( .A(n45), .B(n34), .Z(n22) );
  AO4 U45 ( .A(n23), .B(n22), .C(ratio_r[1]), .D(n34), .Z(n27) );
  ND2 U46 ( .A(n24), .B(n36), .Z(n25) );
  AO2 U47 ( .A(n28), .B(n27), .C(n26), .D(n25), .Z(n31) );
  IVP U48 ( .A(n29), .Z(n30) );
  AO3 U49 ( .A(state[2]), .B(n32), .C(n31), .D(n30), .Z(nstate[1]) );
  NR2 U50 ( .A(n55), .B(n33), .Z(n41) );
  NR2 U51 ( .A(n35), .B(n34), .Z(n37) );
  ND2 U52 ( .A(n37), .B(n36), .Z(n39) );
  AO3 U53 ( .A(n41), .B(n40), .C(n39), .D(n38), .Z(nstate[2]) );
  AO2 U54 ( .A(ratio_r[2]), .B(wr), .C(rd), .D(n62), .Z(n46) );
  NR2 U55 ( .A(n55), .B(n46), .Z(n42) );
  ND2 U56 ( .A(n42), .B(n45), .Z(n48) );
  ND4 U58 ( .A(cmd_cnt[0]), .B(n46), .C(1'b1), .D(n45), .Z(n44) );
  AO3 U59 ( .A(cmd_cnt[0]), .B(n48), .C(n44), .D(n51), .Z(n75) );
  AO3 U60 ( .A(n46), .B(n58), .C(n45), .D(n51), .Z(n49) );
  ND2 U61 ( .A(cmd_cnt[0]), .B(n60), .Z(n47) );
  AO4 U62 ( .A(n49), .B(n60), .C(n48), .D(n47), .Z(n74) );
  ND2 U63 ( .A(ratio[2]), .B(n55), .Z(n50) );
  AO7 U64 ( .A(n55), .B(n62), .C(n50), .Z(n72) );
  ND2 U65 ( .A(ratio_r[0]), .B(n51), .Z(n53) );
  ND2 U66 ( .A(n55), .B(ratio[0]), .Z(n52) );
  ND2 U67 ( .A(n53), .B(n52), .Z(n71) );
  ND2 U68 ( .A(ratio[1]), .B(n55), .Z(n54) );
  AO7 U69 ( .A(n55), .B(n56), .C(n54), .Z(n70) );
endmodule


module apb_master_if ( awaddr_ctrl, waddr_ren, waddr_fe, wdata_strb, data_ren, 
        data_fe, araddr_ctrl, raddr_ren, raddr_fe, rdata_serr, rdata_wen, 
        rdata_ff, wr_resp_2_axi, wr_resp_id_2_axi, wr_2_axi, access_ratio, 
        PCLK, PRESETn, PSEL, PENABLE, PADDR, PPROT, PWRITE, PWDATA, PSTRB, 
        PREADY, PRDATA, PSLVERR, decode_err_BAR );
  input [42:0] awaddr_ctrl;
  input [36:0] wdata_strb;
  input [42:0] araddr_ctrl;
  output [38:0] rdata_serr;
  output [1:0] wr_resp_2_axi;
  output [3:0] wr_resp_id_2_axi;
  input [2:0] access_ratio;
  output [31:0] PADDR;
  output [2:0] PPROT;
  output [31:0] PWDATA;
  output [3:0] PSTRB;
  input [31:0] PRDATA;
  input waddr_fe, data_fe, raddr_fe, rdata_ff, PCLK, PRESETn, PREADY, PSLVERR,
         decode_err_BAR;
  output waddr_ren, data_ren, raddr_ren, rdata_wen, wr_2_axi, PSEL, PENABLE,
         PWRITE;
  wire   decode_err, _0_net_, apb_wr, apb_wr_complete, N377, n259, n260, n261,
         n262, n263, n264, n265, n266, n267, n268, n269, n270, n271, n272,
         n273, n274, n275, n276, n277, n278, n279, n280, n281, n282, n283,
         n284, n285, n286, n287, n288, n289, n290, n291, n292, n293, n294,
         n295, n296, n297, n298, n299, n300, n301, n302, n303, n304, n305,
         n306, n307, n308, n309, n310, n311, n312, n313, n314, n315, n316,
         n317, n318, n319, n320, n321, n322, n323, n324, n325, n326, n327,
         n328, n329, n330, n331, n332, n333, n334, n336, n337, n1, n2, n3, n4,
         n5, n6, n7, n8, n9, n10, n11, n12, n13, n14, n15, n16, n17, n18, n19,
         n20, n21, n22, n23, n24, n25, n26, n27, n28, n29, n30, n31, n32, n33,
         n34, n35, n36, n37, n38, n39, n40, n41, n42, n43, n44, n45, n46, n47,
         n48, n49, n50, n51, n52, n53, n54, n55, n56, n57, n58, n59, n60, n61,
         n62, n63, n64, n65, n66, n67, n68, n69, n70, n71, n72, n73, n74, n75,
         n76, n77, n78, n79, n80, n81, n82, n83, n84, n85, n86, n87, n88, n89,
         n90, n91, n92, n93, n94, n95, n96, n97, n98, n99, n100, n101, n102,
         n103, n104, n105, n106, n107, n108, n109, n110, n111, n112, n113,
         n114, n115, n116, n117, n118, n119, n120, n121, n122, n123, n124,
         n125, n126, n127, n128, n129, n130, n131, n132, n133, n134, n135,
         n136, n137, n138, n139, n140, n141, n142, n143, n144, n145, n146,
         n147, n148, n149, n150, n151, n152, n153, n154, n155, n156, n157,
         n158, n159, n160, n161, n162, n163, n164, n165, n166, n167, n168,
         n169, n170, n171, n172, n173, n174, n175, n176, n177, n178, n179,
         n180, n181, n182, n183, n184, n185, n186, n187, n188, n189, n190,
         n191, n192, n193, n194, n195, n196, n197, n198, n199, n200, n201,
         n202, n203, n204, n205, n206, n207, n208, n209, n210, n211, n212,
         n213, n214, n215, n216, n217, n218, n219, n220, n221, n222, n223,
         n224, n225, n226, n227, n228, n229, n230, n231, n232, n233, n234,
         n235, n236, n237, n238, n239, n240, n241;
  wire   [16:0] pslverr;
  wire   [16:0] dec_err;
  wire   [2:0] state;
  wire   [2:0] nstate;
  wire   [3:0] w_count;
  wire   [3:0] r_count;
  tri   [42:0] awaddr_ctrl;
  tri   waddr_ren;
  tri   waddr_fe;
  tri   [36:32] wdata_strb;
  tri   data_fe;
  tri   [42:4] araddr_ctrl;
  tri   raddr_ren;
  tri   raddr_fe;
  tri   \rdata_serr[37] ;
  tri   \rdata_serr[36] ;
  tri   \PRDATA[31] ;
  tri   \PRDATA[30] ;
  tri   \PRDATA[29] ;
  tri   \PRDATA[28] ;
  tri   \PRDATA[27] ;
  tri   \PRDATA[26] ;
  tri   \PRDATA[25] ;
  tri   \PRDATA[24] ;
  tri   \PRDATA[23] ;
  tri   \PRDATA[22] ;
  tri   \PRDATA[21] ;
  tri   \PRDATA[20] ;
  tri   \PRDATA[19] ;
  tri   \PRDATA[18] ;
  tri   \PRDATA[17] ;
  tri   \PRDATA[16] ;
  tri   \PRDATA[15] ;
  tri   \PRDATA[14] ;
  tri   \PRDATA[13] ;
  tri   \PRDATA[12] ;
  tri   \PRDATA[11] ;
  tri   \PRDATA[10] ;
  tri   \PRDATA[9] ;
  tri   \PRDATA[8] ;
  tri   \PRDATA[7] ;
  tri   \PRDATA[6] ;
  tri   \PRDATA[5] ;
  tri   \PRDATA[4] ;
  tri   \PRDATA[3] ;
  tri   \PRDATA[2] ;
  tri   \PRDATA[1] ;
  tri   \PRDATA[0] ;
  tri   \araddr_ctrl[3] ;
  tri   \araddr_ctrl[2] ;
  tri   \araddr_ctrl[1] ;
  tri   \araddr_ctrl[0] ;
  tri   rdata_wen;
  tri   rdata_ff;
  tri   PCLK;
  tri   PRESETn;
  tri   \wdata_strb[31] ;
  tri   \wdata_strb[30] ;
  tri   \wdata_strb[29] ;
  tri   \wdata_strb[28] ;
  tri   \wdata_strb[27] ;
  tri   \wdata_strb[26] ;
  tri   \wdata_strb[25] ;
  tri   \wdata_strb[24] ;
  tri   \wdata_strb[23] ;
  tri   \wdata_strb[22] ;
  tri   \wdata_strb[21] ;
  tri   \wdata_strb[20] ;
  tri   \wdata_strb[19] ;
  tri   \wdata_strb[18] ;
  tri   \wdata_strb[17] ;
  tri   \wdata_strb[16] ;
  tri   \wdata_strb[15] ;
  tri   \wdata_strb[14] ;
  tri   \wdata_strb[13] ;
  tri   \wdata_strb[12] ;
  tri   \wdata_strb[11] ;
  tri   \wdata_strb[10] ;
  tri   \wdata_strb[9] ;
  tri   \wdata_strb[8] ;
  tri   \wdata_strb[7] ;
  tri   \wdata_strb[6] ;
  tri   \wdata_strb[5] ;
  tri   \wdata_strb[4] ;
  tri   \wdata_strb[3] ;
  tri   \wdata_strb[2] ;
  tri   \wdata_strb[1] ;
  tri   \wdata_strb[0] ;
  tri   \rdata_serr[38] ;
  assign data_ren = waddr_ren;
  assign rdata_serr[35] = \PRDATA[31] ;
  assign \PRDATA[31]  = PRDATA[31];
  assign rdata_serr[34] = \PRDATA[30] ;
  assign \PRDATA[30]  = PRDATA[30];
  assign rdata_serr[33] = \PRDATA[29] ;
  assign \PRDATA[29]  = PRDATA[29];
  assign rdata_serr[32] = \PRDATA[28] ;
  assign \PRDATA[28]  = PRDATA[28];
  assign rdata_serr[31] = \PRDATA[27] ;
  assign \PRDATA[27]  = PRDATA[27];
  assign rdata_serr[30] = \PRDATA[26] ;
  assign \PRDATA[26]  = PRDATA[26];
  assign rdata_serr[29] = \PRDATA[25] ;
  assign \PRDATA[25]  = PRDATA[25];
  assign rdata_serr[28] = \PRDATA[24] ;
  assign \PRDATA[24]  = PRDATA[24];
  assign rdata_serr[27] = \PRDATA[23] ;
  assign \PRDATA[23]  = PRDATA[23];
  assign rdata_serr[26] = \PRDATA[22] ;
  assign \PRDATA[22]  = PRDATA[22];
  assign rdata_serr[25] = \PRDATA[21] ;
  assign \PRDATA[21]  = PRDATA[21];
  assign rdata_serr[24] = \PRDATA[20] ;
  assign \PRDATA[20]  = PRDATA[20];
  assign rdata_serr[23] = \PRDATA[19] ;
  assign \PRDATA[19]  = PRDATA[19];
  assign rdata_serr[22] = \PRDATA[18] ;
  assign \PRDATA[18]  = PRDATA[18];
  assign rdata_serr[21] = \PRDATA[17] ;
  assign \PRDATA[17]  = PRDATA[17];
  assign rdata_serr[20] = \PRDATA[16] ;
  assign \PRDATA[16]  = PRDATA[16];
  assign rdata_serr[19] = \PRDATA[15] ;
  assign \PRDATA[15]  = PRDATA[15];
  assign rdata_serr[18] = \PRDATA[14] ;
  assign \PRDATA[14]  = PRDATA[14];
  assign rdata_serr[17] = \PRDATA[13] ;
  assign \PRDATA[13]  = PRDATA[13];
  assign rdata_serr[16] = \PRDATA[12] ;
  assign \PRDATA[12]  = PRDATA[12];
  assign rdata_serr[15] = \PRDATA[11] ;
  assign \PRDATA[11]  = PRDATA[11];
  assign rdata_serr[14] = \PRDATA[10] ;
  assign \PRDATA[10]  = PRDATA[10];
  assign rdata_serr[13] = \PRDATA[9] ;
  assign \PRDATA[9]  = PRDATA[9];
  assign rdata_serr[12] = \PRDATA[8] ;
  assign \PRDATA[8]  = PRDATA[8];
  assign rdata_serr[11] = \PRDATA[7] ;
  assign \PRDATA[7]  = PRDATA[7];
  assign rdata_serr[10] = \PRDATA[6] ;
  assign \PRDATA[6]  = PRDATA[6];
  assign rdata_serr[9] = \PRDATA[5] ;
  assign \PRDATA[5]  = PRDATA[5];
  assign rdata_serr[8] = \PRDATA[4] ;
  assign \PRDATA[4]  = PRDATA[4];
  assign rdata_serr[7] = \PRDATA[3] ;
  assign \PRDATA[3]  = PRDATA[3];
  assign rdata_serr[6] = \PRDATA[2] ;
  assign \PRDATA[2]  = PRDATA[2];
  assign rdata_serr[5] = \PRDATA[1] ;
  assign \PRDATA[1]  = PRDATA[1];
  assign rdata_serr[4] = \PRDATA[0] ;
  assign \PRDATA[0]  = PRDATA[0];
  assign rdata_serr[3] = \araddr_ctrl[3] ;
  assign \araddr_ctrl[3]  = araddr_ctrl[3];
  assign rdata_serr[2] = \araddr_ctrl[2] ;
  assign \araddr_ctrl[2]  = araddr_ctrl[2];
  assign rdata_serr[1] = \araddr_ctrl[1] ;
  assign \araddr_ctrl[1]  = araddr_ctrl[1];
  assign rdata_serr[0] = \araddr_ctrl[0] ;
  assign \araddr_ctrl[0]  = araddr_ctrl[0];
  assign PWDATA[31] = \wdata_strb[31] ;
  assign \wdata_strb[31]  = wdata_strb[31];
  assign PWDATA[30] = \wdata_strb[30] ;
  assign \wdata_strb[30]  = wdata_strb[30];
  assign PWDATA[29] = \wdata_strb[29] ;
  assign \wdata_strb[29]  = wdata_strb[29];
  assign PWDATA[28] = \wdata_strb[28] ;
  assign \wdata_strb[28]  = wdata_strb[28];
  assign PWDATA[27] = \wdata_strb[27] ;
  assign \wdata_strb[27]  = wdata_strb[27];
  assign PWDATA[26] = \wdata_strb[26] ;
  assign \wdata_strb[26]  = wdata_strb[26];
  assign PWDATA[25] = \wdata_strb[25] ;
  assign \wdata_strb[25]  = wdata_strb[25];
  assign PWDATA[24] = \wdata_strb[24] ;
  assign \wdata_strb[24]  = wdata_strb[24];
  assign PWDATA[23] = \wdata_strb[23] ;
  assign \wdata_strb[23]  = wdata_strb[23];
  assign PWDATA[22] = \wdata_strb[22] ;
  assign \wdata_strb[22]  = wdata_strb[22];
  assign PWDATA[21] = \wdata_strb[21] ;
  assign \wdata_strb[21]  = wdata_strb[21];
  assign PWDATA[20] = \wdata_strb[20] ;
  assign \wdata_strb[20]  = wdata_strb[20];
  assign PWDATA[19] = \wdata_strb[19] ;
  assign \wdata_strb[19]  = wdata_strb[19];
  assign PWDATA[18] = \wdata_strb[18] ;
  assign \wdata_strb[18]  = wdata_strb[18];
  assign PWDATA[17] = \wdata_strb[17] ;
  assign \wdata_strb[17]  = wdata_strb[17];
  assign PWDATA[16] = \wdata_strb[16] ;
  assign \wdata_strb[16]  = wdata_strb[16];
  assign PWDATA[15] = \wdata_strb[15] ;
  assign \wdata_strb[15]  = wdata_strb[15];
  assign PWDATA[14] = \wdata_strb[14] ;
  assign \wdata_strb[14]  = wdata_strb[14];
  assign PWDATA[13] = \wdata_strb[13] ;
  assign \wdata_strb[13]  = wdata_strb[13];
  assign PWDATA[12] = \wdata_strb[12] ;
  assign \wdata_strb[12]  = wdata_strb[12];
  assign PWDATA[11] = \wdata_strb[11] ;
  assign \wdata_strb[11]  = wdata_strb[11];
  assign PWDATA[10] = \wdata_strb[10] ;
  assign \wdata_strb[10]  = wdata_strb[10];
  assign PWDATA[9] = \wdata_strb[9] ;
  assign \wdata_strb[9]  = wdata_strb[9];
  assign PWDATA[8] = \wdata_strb[8] ;
  assign \wdata_strb[8]  = wdata_strb[8];
  assign PWDATA[7] = \wdata_strb[7] ;
  assign \wdata_strb[7]  = wdata_strb[7];
  assign PWDATA[6] = \wdata_strb[6] ;
  assign \wdata_strb[6]  = wdata_strb[6];
  assign PWDATA[5] = \wdata_strb[5] ;
  assign \wdata_strb[5]  = wdata_strb[5];
  assign PWDATA[4] = \wdata_strb[4] ;
  assign \wdata_strb[4]  = wdata_strb[4];
  assign PWDATA[3] = \wdata_strb[3] ;
  assign \wdata_strb[3]  = wdata_strb[3];
  assign PWDATA[2] = \wdata_strb[2] ;
  assign \wdata_strb[2]  = wdata_strb[2];
  assign PWDATA[1] = \wdata_strb[1] ;
  assign \wdata_strb[1]  = wdata_strb[1];
  assign PWDATA[0] = \wdata_strb[0] ;
  assign \wdata_strb[0]  = wdata_strb[0];
  assign decode_err = decode_err_BAR;
  assign PSEL = N377;

  arbiter ARBITER_DUT ( .clk(PCLK), .rstn(PRESETn), .wr_avail(_0_net_), 
        .ra_avail(n336), .rd_avail(n337), .wr(apb_wr), .rd(rdata_wen), .ratio(
        access_ratio), .wr_en(waddr_ren), .rd_en(raddr_ren) );
  FD2 \state_reg[0]  ( .D(nstate[0]), .CP(PCLK), .CD(PRESETn), .Q(state[0]), 
        .QN(n241) );
  FD2 \state_reg[1]  ( .D(nstate[1]), .CP(PCLK), .CD(PRESETn), .Q(state[1]), 
        .QN(n215) );
  FD2 \state_reg[2]  ( .D(nstate[2]), .CP(PCLK), .CD(PRESETn), .Q(state[2]) );
  FD2 wr_2_axi_reg ( .D(apb_wr_complete), .CP(PCLK), .CD(PRESETn), .Q(wr_2_axi) );
  FD2 \w_count_reg[0]  ( .D(n330), .CP(PCLK), .CD(PRESETn), .Q(w_count[0]), 
        .QN(n200) );
  FD2 \w_count_reg[1]  ( .D(n331), .CP(PCLK), .CD(PRESETn), .Q(w_count[1]), 
        .QN(n210) );
  FD2 \w_count_reg[2]  ( .D(n332), .CP(PCLK), .CD(PRESETn), .Q(w_count[2]), 
        .QN(n201) );
  FD2 \w_count_reg[3]  ( .D(n333), .CP(PCLK), .CD(PRESETn), .Q(w_count[3]), 
        .QN(n212) );
  FD2 \err_reg[0]  ( .D(n313), .CP(PCLK), .CD(PRESETn), .QN(n216) );
  FD2 \err_reg[1]  ( .D(n312), .CP(PCLK), .CD(PRESETn), .QN(n226) );
  FD2 \err_reg[2]  ( .D(n311), .CP(PCLK), .CD(PRESETn), .QN(n227) );
  FD2 \err_reg[3]  ( .D(n310), .CP(PCLK), .CD(PRESETn), .QN(n228) );
  FD2 \err_reg[4]  ( .D(n309), .CP(PCLK), .CD(PRESETn), .QN(n229) );
  FD2 \err_reg[5]  ( .D(n308), .CP(PCLK), .CD(PRESETn), .QN(n230) );
  FD2 \err_reg[6]  ( .D(n307), .CP(PCLK), .CD(PRESETn), .QN(n231) );
  FD2 \err_reg[7]  ( .D(n306), .CP(PCLK), .CD(PRESETn), .QN(n232) );
  FD2 \err_reg[8]  ( .D(n305), .CP(PCLK), .CD(PRESETn), .QN(n233) );
  FD2 \err_reg[9]  ( .D(n304), .CP(PCLK), .CD(PRESETn), .QN(n234) );
  FD2 \err_reg[10]  ( .D(n303), .CP(PCLK), .CD(PRESETn), .QN(n235) );
  FD2 \err_reg[11]  ( .D(n302), .CP(PCLK), .CD(PRESETn), .QN(n236) );
  FD2 \err_reg[12]  ( .D(n301), .CP(PCLK), .CD(PRESETn), .QN(n237) );
  FD2 \err_reg[13]  ( .D(n300), .CP(PCLK), .CD(PRESETn), .QN(n238) );
  FD2 \err_reg[14]  ( .D(n299), .CP(PCLK), .CD(PRESETn), .QN(n239) );
  FD2 \err_reg[15]  ( .D(n298), .CP(PCLK), .CD(PRESETn), .QN(n240) );
  FD2 \d_err_reg[15]  ( .D(n314), .CP(PCLK), .CD(PRESETn), .QN(n225) );
  FD2 \d_err_reg[14]  ( .D(n315), .CP(PCLK), .CD(PRESETn), .QN(n224) );
  FD2 \d_err_reg[13]  ( .D(n316), .CP(PCLK), .CD(PRESETn), .QN(n223) );
  FD2 \d_err_reg[12]  ( .D(n317), .CP(PCLK), .CD(PRESETn), .QN(n209) );
  FD2 \d_err_reg[11]  ( .D(n318), .CP(PCLK), .CD(PRESETn), .QN(n208) );
  FD2 \d_err_reg[10]  ( .D(n319), .CP(PCLK), .CD(PRESETn), .QN(n207) );
  FD2 \d_err_reg[9]  ( .D(n320), .CP(PCLK), .CD(PRESETn), .QN(n206) );
  FD2 \d_err_reg[8]  ( .D(n321), .CP(PCLK), .CD(PRESETn), .QN(n205) );
  FD2 \d_err_reg[7]  ( .D(n322), .CP(PCLK), .CD(PRESETn), .QN(n204) );
  FD2 \d_err_reg[6]  ( .D(n323), .CP(PCLK), .CD(PRESETn), .QN(n222) );
  FD2 \d_err_reg[5]  ( .D(n324), .CP(PCLK), .CD(PRESETn), .QN(n221) );
  FD2 \d_err_reg[4]  ( .D(n325), .CP(PCLK), .CD(PRESETn), .QN(n220) );
  FD2 \d_err_reg[3]  ( .D(n326), .CP(PCLK), .CD(PRESETn), .QN(n219) );
  FD2 \d_err_reg[2]  ( .D(n327), .CP(PCLK), .CD(PRESETn), .QN(n218) );
  FD2 \d_err_reg[1]  ( .D(n328), .CP(PCLK), .CD(PRESETn), .QN(n217) );
  FD2 \d_err_reg[0]  ( .D(n329), .CP(PCLK), .CD(PRESETn), .QN(n203) );
  FD2 \dec_err_reg[15]  ( .D(n282), .CP(PCLK), .CD(PRESETn), .Q(dec_err[15])
         );
  FD2 \dec_err_reg[14]  ( .D(n283), .CP(PCLK), .CD(PRESETn), .Q(dec_err[14])
         );
  FD2 \dec_err_reg[13]  ( .D(n284), .CP(PCLK), .CD(PRESETn), .Q(dec_err[13])
         );
  FD2 \dec_err_reg[12]  ( .D(n285), .CP(PCLK), .CD(PRESETn), .Q(dec_err[12])
         );
  FD2 \dec_err_reg[11]  ( .D(n286), .CP(PCLK), .CD(PRESETn), .Q(dec_err[11])
         );
  FD2 \dec_err_reg[10]  ( .D(n287), .CP(PCLK), .CD(PRESETn), .Q(dec_err[10])
         );
  FD2 \dec_err_reg[9]  ( .D(n288), .CP(PCLK), .CD(PRESETn), .Q(dec_err[9]) );
  FD2 \dec_err_reg[8]  ( .D(n289), .CP(PCLK), .CD(PRESETn), .Q(dec_err[8]) );
  FD2 \dec_err_reg[7]  ( .D(n290), .CP(PCLK), .CD(PRESETn), .Q(dec_err[7]) );
  FD2 \dec_err_reg[6]  ( .D(n291), .CP(PCLK), .CD(PRESETn), .Q(dec_err[6]) );
  FD2 \dec_err_reg[5]  ( .D(n292), .CP(PCLK), .CD(PRESETn), .Q(dec_err[5]) );
  FD2 \dec_err_reg[4]  ( .D(n293), .CP(PCLK), .CD(PRESETn), .Q(dec_err[4]) );
  FD2 \dec_err_reg[3]  ( .D(n294), .CP(PCLK), .CD(PRESETn), .Q(dec_err[3]) );
  FD2 \dec_err_reg[2]  ( .D(n295), .CP(PCLK), .CD(PRESETn), .Q(dec_err[2]) );
  FD2 \dec_err_reg[1]  ( .D(n296), .CP(PCLK), .CD(PRESETn), .Q(dec_err[1]) );
  FD2 \dec_err_reg[0]  ( .D(n297), .CP(PCLK), .CD(PRESETn), .Q(dec_err[0]) );
  FD2 \pslverr_reg[15]  ( .D(n267), .CP(PCLK), .CD(PRESETn), .Q(pslverr[15])
         );
  FD2 \pslverr_reg[14]  ( .D(n268), .CP(PCLK), .CD(PRESETn), .Q(pslverr[14])
         );
  FD2 \pslverr_reg[13]  ( .D(n269), .CP(PCLK), .CD(PRESETn), .Q(pslverr[13])
         );
  FD2 \pslverr_reg[12]  ( .D(n270), .CP(PCLK), .CD(PRESETn), .Q(pslverr[12])
         );
  FD2 \pslverr_reg[11]  ( .D(n271), .CP(PCLK), .CD(PRESETn), .Q(pslverr[11])
         );
  FD2 \pslverr_reg[10]  ( .D(n272), .CP(PCLK), .CD(PRESETn), .Q(pslverr[10])
         );
  FD2 \pslverr_reg[9]  ( .D(n273), .CP(PCLK), .CD(PRESETn), .Q(pslverr[9]) );
  FD2 \pslverr_reg[8]  ( .D(n274), .CP(PCLK), .CD(PRESETn), .Q(pslverr[8]) );
  FD2 \pslverr_reg[7]  ( .D(n275), .CP(PCLK), .CD(PRESETn), .Q(pslverr[7]) );
  FD2 \pslverr_reg[6]  ( .D(n276), .CP(PCLK), .CD(PRESETn), .Q(pslverr[6]) );
  FD2 \pslverr_reg[5]  ( .D(n277), .CP(PCLK), .CD(PRESETn), .Q(pslverr[5]) );
  FD2 \pslverr_reg[4]  ( .D(n278), .CP(PCLK), .CD(PRESETn), .Q(pslverr[4]) );
  FD2 \pslverr_reg[3]  ( .D(n279), .CP(PCLK), .CD(PRESETn), .Q(pslverr[3]) );
  FD2 \pslverr_reg[2]  ( .D(n280), .CP(PCLK), .CD(PRESETn), .Q(pslverr[2]) );
  FD2 \pslverr_reg[1]  ( .D(n281), .CP(PCLK), .CD(PRESETn), .Q(pslverr[1]) );
  FD2 \pslverr_reg[0]  ( .D(n334), .CP(PCLK), .CD(PRESETn), .Q(pslverr[0]) );
  FD2 \r_count_reg[0]  ( .D(n266), .CP(PCLK), .CD(PRESETn), .Q(r_count[0]), 
        .QN(n213) );
  FD2 \r_count_reg[1]  ( .D(n263), .CP(PCLK), .CD(PRESETn), .QN(n211) );
  FD2 \r_count_reg[2]  ( .D(n264), .CP(PCLK), .CD(PRESETn), .QN(n202) );
  FD2 \r_count_reg[3]  ( .D(n265), .CP(PCLK), .CD(PRESETn), .Q(r_count[3]), 
        .QN(n214) );
  FD2 \wr_resp_id_2_axi_reg[3]  ( .D(n262), .CP(PCLK), .CD(PRESETn), .Q(
        wr_resp_id_2_axi[3]) );
  FD2 \wr_resp_id_2_axi_reg[2]  ( .D(n261), .CP(PCLK), .CD(PRESETn), .Q(
        wr_resp_id_2_axi[2]) );
  FD2 \wr_resp_id_2_axi_reg[1]  ( .D(n260), .CP(PCLK), .CD(PRESETn), .Q(
        wr_resp_id_2_axi[1]) );
  FD2 \wr_resp_id_2_axi_reg[0]  ( .D(n259), .CP(PCLK), .CD(PRESETn), .Q(
        wr_resp_id_2_axi[0]) );
  NR2 U3 ( .A(state[0]), .B(state[2]), .Z(n96) );
  ND2 U4 ( .A(n96), .B(state[1]), .Z(n190) );
  IVP U5 ( .A(PREADY), .Z(n100) );
  NR2 U6 ( .A(n190), .B(n100), .Z(apb_wr) );
  NR2 U7 ( .A(waddr_fe), .B(data_fe), .Z(_0_net_) );
  NR2 U8 ( .A(state[2]), .B(n241), .Z(n103) );
  ND2 U9 ( .A(n103), .B(n215), .Z(n104) );
  AN2P U10 ( .A(n190), .B(n104), .Z(n93) );
  IVP U11 ( .A(n93), .Z(PWRITE) );
  ND2 U12 ( .A(awaddr_ctrl[18]), .B(PWRITE), .Z(n2) );
  ND2 U13 ( .A(n93), .B(araddr_ctrl[18]), .Z(n1) );
  ND2 U14 ( .A(n2), .B(n1), .Z(PADDR[14]) );
  ND2 U15 ( .A(awaddr_ctrl[17]), .B(PWRITE), .Z(n4) );
  ND2 U16 ( .A(n93), .B(araddr_ctrl[17]), .Z(n3) );
  ND2 U17 ( .A(n4), .B(n3), .Z(PADDR[13]) );
  ND2 U18 ( .A(awaddr_ctrl[16]), .B(PWRITE), .Z(n6) );
  ND2 U19 ( .A(n93), .B(araddr_ctrl[16]), .Z(n5) );
  ND2 U20 ( .A(n6), .B(n5), .Z(PADDR[12]) );
  ND2 U21 ( .A(awaddr_ctrl[19]), .B(PWRITE), .Z(n8) );
  ND2 U22 ( .A(n93), .B(araddr_ctrl[19]), .Z(n7) );
  ND2 U23 ( .A(n8), .B(n7), .Z(PADDR[15]) );
  IVP U24 ( .A(rdata_ff), .Z(n337) );
  IVP U25 ( .A(raddr_fe), .Z(n336) );
  ND2 U26 ( .A(n96), .B(n215), .Z(N377) );
  OR2P U27 ( .A(n212), .B(awaddr_ctrl[39]), .Z(n15) );
  AO1P U28 ( .A(awaddr_ctrl[37]), .B(n210), .C(awaddr_ctrl[36]), .D(n200), .Z(
        n9) );
  AO4 U29 ( .A(awaddr_ctrl[37]), .B(n210), .C(awaddr_ctrl[38]), .D(n201), .Z(
        n17) );
  ND2 U30 ( .A(awaddr_ctrl[39]), .B(n212), .Z(n13) );
  ND2 U31 ( .A(awaddr_ctrl[38]), .B(n201), .Z(n18) );
  AO3 U32 ( .A(n9), .B(n17), .C(n13), .D(n18), .Z(n10) );
  ND2 U33 ( .A(n15), .B(n10), .Z(n11) );
  NR2 U34 ( .A(apb_wr), .B(n11), .Z(n131) );
  IVP U35 ( .A(n131), .Z(n114) );
  IVP U36 ( .A(n11), .Z(n22) );
  ND2 U37 ( .A(awaddr_ctrl[37]), .B(n210), .Z(n14) );
  ND2 U38 ( .A(awaddr_ctrl[36]), .B(n200), .Z(n12) );
  ND4 U39 ( .A(n15), .B(n14), .C(n13), .D(n12), .Z(n16) );
  NR2 U40 ( .A(n17), .B(n16), .Z(n19) );
  AO3 U41 ( .A(awaddr_ctrl[36]), .B(n200), .C(n19), .D(n18), .Z(n107) );
  ND2 U42 ( .A(n22), .B(n107), .Z(n111) );
  IVP U43 ( .A(n111), .Z(n20) );
  ND2 U44 ( .A(w_count[1]), .B(w_count[0]), .Z(n116) );
  ND2 U45 ( .A(n20), .B(n116), .Z(n21) );
  ND2 U46 ( .A(n114), .B(n21), .Z(n109) );
  ND2 U47 ( .A(apb_wr), .B(n22), .Z(n125) );
  IVP U48 ( .A(n125), .Z(n23) );
  ND2 U49 ( .A(n23), .B(n107), .Z(n113) );
  NR2 U50 ( .A(n116), .B(n113), .Z(n108) );
  AO2 U51 ( .A(w_count[2]), .B(n109), .C(n108), .D(n201), .Z(n24) );
  IVP U52 ( .A(n24), .Z(n332) );
  AN2P U53 ( .A(apb_wr), .B(wdata_strb[36]), .Z(apb_wr_complete) );
  NR4 U54 ( .A(pslverr[12]), .B(pslverr[13]), .C(pslverr[14]), .D(pslverr[15]), 
        .Z(n28) );
  NR4 U55 ( .A(pslverr[8]), .B(pslverr[9]), .C(pslverr[10]), .D(pslverr[11]), 
        .Z(n27) );
  NR4 U56 ( .A(pslverr[4]), .B(pslverr[5]), .C(pslverr[6]), .D(pslverr[7]), 
        .Z(n26) );
  NR4 U57 ( .A(pslverr[0]), .B(pslverr[1]), .C(pslverr[2]), .D(pslverr[3]), 
        .Z(n25) );
  ND4 U58 ( .A(n28), .B(n27), .C(n26), .D(n25), .Z(wr_resp_2_axi[1]) );
  NR4 U59 ( .A(dec_err[12]), .B(dec_err[13]), .C(dec_err[14]), .D(dec_err[15]), 
        .Z(n32) );
  NR4 U60 ( .A(dec_err[8]), .B(dec_err[9]), .C(dec_err[10]), .D(dec_err[11]), 
        .Z(n31) );
  NR4 U61 ( .A(dec_err[4]), .B(dec_err[5]), .C(dec_err[6]), .D(dec_err[7]), 
        .Z(n30) );
  NR4 U62 ( .A(dec_err[0]), .B(dec_err[1]), .C(dec_err[2]), .D(dec_err[3]), 
        .Z(n29) );
  ND4 U63 ( .A(n32), .B(n31), .C(n30), .D(n29), .Z(wr_resp_2_axi[0]) );
  AN2P U64 ( .A(wdata_strb[32]), .B(PWRITE), .Z(PSTRB[0]) );
  AN2P U65 ( .A(wdata_strb[33]), .B(PWRITE), .Z(PSTRB[1]) );
  AN2P U66 ( .A(wdata_strb[34]), .B(PWRITE), .Z(PSTRB[2]) );
  AN2P U67 ( .A(wdata_strb[35]), .B(PWRITE), .Z(PSTRB[3]) );
  ND2 U68 ( .A(awaddr_ctrl[4]), .B(PWRITE), .Z(n34) );
  ND2 U69 ( .A(n93), .B(araddr_ctrl[4]), .Z(n33) );
  ND2 U70 ( .A(n34), .B(n33), .Z(PADDR[0]) );
  ND2 U71 ( .A(awaddr_ctrl[5]), .B(PWRITE), .Z(n36) );
  ND2 U72 ( .A(n93), .B(araddr_ctrl[5]), .Z(n35) );
  ND2 U73 ( .A(n36), .B(n35), .Z(PADDR[1]) );
  ND2 U74 ( .A(awaddr_ctrl[6]), .B(PWRITE), .Z(n38) );
  ND2 U75 ( .A(n93), .B(araddr_ctrl[6]), .Z(n37) );
  ND2 U76 ( .A(n38), .B(n37), .Z(PADDR[2]) );
  ND2 U77 ( .A(awaddr_ctrl[7]), .B(PWRITE), .Z(n40) );
  ND2 U78 ( .A(n93), .B(araddr_ctrl[7]), .Z(n39) );
  ND2 U79 ( .A(n40), .B(n39), .Z(PADDR[3]) );
  ND2 U80 ( .A(awaddr_ctrl[8]), .B(PWRITE), .Z(n42) );
  ND2 U81 ( .A(n93), .B(araddr_ctrl[8]), .Z(n41) );
  ND2 U82 ( .A(n42), .B(n41), .Z(PADDR[4]) );
  ND2 U83 ( .A(awaddr_ctrl[9]), .B(PWRITE), .Z(n44) );
  ND2 U84 ( .A(n93), .B(araddr_ctrl[9]), .Z(n43) );
  ND2 U85 ( .A(n44), .B(n43), .Z(PADDR[5]) );
  ND2 U86 ( .A(awaddr_ctrl[10]), .B(PWRITE), .Z(n46) );
  ND2 U87 ( .A(n93), .B(araddr_ctrl[10]), .Z(n45) );
  ND2 U88 ( .A(n46), .B(n45), .Z(PADDR[6]) );
  ND2 U89 ( .A(awaddr_ctrl[11]), .B(PWRITE), .Z(n48) );
  ND2 U90 ( .A(n93), .B(araddr_ctrl[11]), .Z(n47) );
  ND2 U91 ( .A(n48), .B(n47), .Z(PADDR[7]) );
  ND2 U92 ( .A(awaddr_ctrl[12]), .B(PWRITE), .Z(n50) );
  ND2 U93 ( .A(n93), .B(araddr_ctrl[12]), .Z(n49) );
  ND2 U94 ( .A(n50), .B(n49), .Z(PADDR[8]) );
  ND2 U95 ( .A(awaddr_ctrl[13]), .B(PWRITE), .Z(n52) );
  ND2 U96 ( .A(n93), .B(araddr_ctrl[13]), .Z(n51) );
  ND2 U97 ( .A(n52), .B(n51), .Z(PADDR[9]) );
  ND2 U98 ( .A(awaddr_ctrl[14]), .B(PWRITE), .Z(n54) );
  ND2 U99 ( .A(n93), .B(araddr_ctrl[14]), .Z(n53) );
  ND2 U100 ( .A(n54), .B(n53), .Z(PADDR[10]) );
  ND2 U101 ( .A(awaddr_ctrl[15]), .B(PWRITE), .Z(n56) );
  ND2 U102 ( .A(n93), .B(araddr_ctrl[15]), .Z(n55) );
  ND2 U103 ( .A(n56), .B(n55), .Z(PADDR[11]) );
  ND2 U104 ( .A(awaddr_ctrl[20]), .B(PWRITE), .Z(n58) );
  ND2 U105 ( .A(n93), .B(araddr_ctrl[20]), .Z(n57) );
  ND2 U106 ( .A(n58), .B(n57), .Z(PADDR[16]) );
  ND2 U107 ( .A(awaddr_ctrl[21]), .B(PWRITE), .Z(n60) );
  ND2 U108 ( .A(n93), .B(araddr_ctrl[21]), .Z(n59) );
  ND2 U109 ( .A(n60), .B(n59), .Z(PADDR[17]) );
  ND2 U110 ( .A(awaddr_ctrl[22]), .B(PWRITE), .Z(n62) );
  ND2 U111 ( .A(n93), .B(araddr_ctrl[22]), .Z(n61) );
  ND2 U112 ( .A(n62), .B(n61), .Z(PADDR[18]) );
  ND2 U113 ( .A(awaddr_ctrl[23]), .B(PWRITE), .Z(n64) );
  ND2 U114 ( .A(n93), .B(araddr_ctrl[23]), .Z(n63) );
  ND2 U115 ( .A(n64), .B(n63), .Z(PADDR[19]) );
  ND2 U116 ( .A(awaddr_ctrl[24]), .B(PWRITE), .Z(n66) );
  ND2 U117 ( .A(n93), .B(araddr_ctrl[24]), .Z(n65) );
  ND2 U118 ( .A(n66), .B(n65), .Z(PADDR[20]) );
  ND2 U119 ( .A(awaddr_ctrl[25]), .B(PWRITE), .Z(n68) );
  ND2 U120 ( .A(n93), .B(araddr_ctrl[25]), .Z(n67) );
  ND2 U121 ( .A(n68), .B(n67), .Z(PADDR[21]) );
  ND2 U122 ( .A(awaddr_ctrl[26]), .B(PWRITE), .Z(n70) );
  ND2 U123 ( .A(n93), .B(araddr_ctrl[26]), .Z(n69) );
  ND2 U124 ( .A(n70), .B(n69), .Z(PADDR[22]) );
  ND2 U125 ( .A(awaddr_ctrl[27]), .B(PWRITE), .Z(n72) );
  ND2 U126 ( .A(n93), .B(araddr_ctrl[27]), .Z(n71) );
  ND2 U127 ( .A(n72), .B(n71), .Z(PADDR[23]) );
  ND2 U128 ( .A(awaddr_ctrl[28]), .B(PWRITE), .Z(n74) );
  ND2 U129 ( .A(n93), .B(araddr_ctrl[28]), .Z(n73) );
  ND2 U130 ( .A(n74), .B(n73), .Z(PADDR[24]) );
  ND2 U131 ( .A(awaddr_ctrl[29]), .B(PWRITE), .Z(n76) );
  ND2 U132 ( .A(n93), .B(araddr_ctrl[29]), .Z(n75) );
  ND2 U133 ( .A(n76), .B(n75), .Z(PADDR[25]) );
  ND2 U134 ( .A(awaddr_ctrl[30]), .B(PWRITE), .Z(n78) );
  ND2 U135 ( .A(n93), .B(araddr_ctrl[30]), .Z(n77) );
  ND2 U136 ( .A(n78), .B(n77), .Z(PADDR[26]) );
  ND2 U137 ( .A(awaddr_ctrl[31]), .B(PWRITE), .Z(n80) );
  ND2 U138 ( .A(n93), .B(araddr_ctrl[31]), .Z(n79) );
  ND2 U139 ( .A(n80), .B(n79), .Z(PADDR[27]) );
  ND2 U140 ( .A(awaddr_ctrl[32]), .B(PWRITE), .Z(n82) );
  ND2 U141 ( .A(n93), .B(araddr_ctrl[32]), .Z(n81) );
  ND2 U142 ( .A(n82), .B(n81), .Z(PADDR[28]) );
  ND2 U143 ( .A(awaddr_ctrl[33]), .B(PWRITE), .Z(n84) );
  ND2 U144 ( .A(n93), .B(araddr_ctrl[33]), .Z(n83) );
  ND2 U145 ( .A(n84), .B(n83), .Z(PADDR[29]) );
  ND2 U146 ( .A(awaddr_ctrl[34]), .B(PWRITE), .Z(n86) );
  ND2 U147 ( .A(n93), .B(araddr_ctrl[34]), .Z(n85) );
  ND2 U148 ( .A(n86), .B(n85), .Z(PADDR[30]) );
  ND2 U149 ( .A(awaddr_ctrl[35]), .B(PWRITE), .Z(n88) );
  ND2 U150 ( .A(n93), .B(araddr_ctrl[35]), .Z(n87) );
  ND2 U151 ( .A(n88), .B(n87), .Z(PADDR[31]) );
  ND2 U152 ( .A(awaddr_ctrl[40]), .B(PWRITE), .Z(n90) );
  ND2 U153 ( .A(n93), .B(araddr_ctrl[40]), .Z(n89) );
  ND2 U154 ( .A(n90), .B(n89), .Z(PPROT[0]) );
  ND2 U155 ( .A(awaddr_ctrl[41]), .B(PWRITE), .Z(n92) );
  ND2 U156 ( .A(n93), .B(araddr_ctrl[41]), .Z(n91) );
  ND2 U157 ( .A(n92), .B(n91), .Z(PPROT[1]) );
  ND2 U158 ( .A(awaddr_ctrl[42]), .B(PWRITE), .Z(n95) );
  ND2 U159 ( .A(n93), .B(araddr_ctrl[42]), .Z(n94) );
  ND2 U160 ( .A(n95), .B(n94), .Z(PPROT[2]) );
  IVP U161 ( .A(n96), .Z(n105) );
  NR2 U162 ( .A(state[0]), .B(state[1]), .Z(n97) );
  ND2 U163 ( .A(state[2]), .B(n97), .Z(n189) );
  ND2 U164 ( .A(n105), .B(n189), .Z(n98) );
  ND2 U165 ( .A(PREADY), .B(n98), .Z(n99) );
  EO1 U166 ( .A(n99), .B(N377), .C(waddr_ren), .D(raddr_ren), .Z(nstate[0]) );
  NR2 U167 ( .A(n100), .B(n189), .Z(rdata_wen) );
  NR2 U168 ( .A(n105), .B(waddr_ren), .Z(n101) );
  AO7 U169 ( .A(rdata_wen), .B(n101), .C(raddr_ren), .Z(n102) );
  AO3 U170 ( .A(PREADY), .B(n190), .C(n104), .D(n102), .Z(nstate[1]) );
  EON1 U171 ( .A(PREADY), .B(n189), .C(state[1]), .D(n103), .Z(nstate[2]) );
  ND2 U172 ( .A(n105), .B(n104), .Z(n106) );
  NR2 U173 ( .A(decode_err), .B(n106), .Z(rdata_serr[36]) );
  IVP U174 ( .A(PSLVERR), .Z(n134) );
  NR2 U175 ( .A(n134), .B(n106), .Z(rdata_serr[37]) );
  NR2 U176 ( .A(n131), .B(n107), .Z(n168) );
  EO1 U177 ( .A(n168), .B(n216), .C(pslverr[0]), .D(n168), .Z(n334) );
  ND2 U178 ( .A(w_count[3]), .B(n201), .Z(n123) );
  NR2 U179 ( .A(n201), .B(w_count[3]), .Z(n119) );
  AO2 U180 ( .A(w_count[3]), .B(n109), .C(n119), .D(n108), .Z(n110) );
  AO7 U181 ( .A(n123), .B(n111), .C(n110), .Z(n333) );
  ND2 U182 ( .A(w_count[0]), .B(n210), .Z(n118) );
  ND2 U183 ( .A(w_count[1]), .B(n200), .Z(n121) );
  EO1 U184 ( .A(w_count[1]), .B(n131), .C(n121), .D(n111), .Z(n112) );
  AO7 U185 ( .A(n118), .B(n113), .C(n112), .Z(n331) );
  AO2 U186 ( .A(w_count[0]), .B(n114), .C(n113), .D(n200), .Z(n330) );
  NR2 U187 ( .A(w_count[1]), .B(w_count[0]), .Z(n126) );
  NR2 U188 ( .A(w_count[3]), .B(w_count[2]), .Z(n117) );
  AO6 U189 ( .A(n126), .B(n117), .C(n125), .Z(n136) );
  OR2P U190 ( .A(n125), .B(n136), .Z(n133) );
  NR2 U191 ( .A(n131), .B(n136), .Z(n135) );
  AO4 U192 ( .A(decode_err), .B(n133), .C(n135), .D(n203), .Z(n329) );
  AO6 U193 ( .A(n117), .B(n210), .C(n125), .Z(n138) );
  IVP U194 ( .A(decode_err), .Z(n115) );
  ND2 U195 ( .A(n136), .B(n115), .Z(n132) );
  NR2 U196 ( .A(n131), .B(n138), .Z(n137) );
  AO4 U197 ( .A(n138), .B(n132), .C(n137), .D(n217), .Z(n328) );
  AO6 U198 ( .A(n117), .B(n200), .C(n125), .Z(n140) );
  NR2 U199 ( .A(n131), .B(n140), .Z(n139) );
  AO4 U200 ( .A(n140), .B(n132), .C(n139), .D(n218), .Z(n327) );
  ND2 U201 ( .A(n136), .B(n116), .Z(n130) );
  AO7 U202 ( .A(n117), .B(n125), .C(n130), .Z(n141) );
  NR2 U203 ( .A(n131), .B(n141), .Z(n142) );
  AO4 U204 ( .A(n142), .B(n219), .C(n141), .D(n132), .Z(n326) );
  AO6 U205 ( .A(n126), .B(n212), .C(n125), .Z(n144) );
  NR2 U206 ( .A(n131), .B(n144), .Z(n143) );
  AO4 U207 ( .A(n144), .B(n132), .C(n143), .D(n220), .Z(n325) );
  ND2 U208 ( .A(n136), .B(n118), .Z(n127) );
  IVP U209 ( .A(n119), .Z(n120) );
  ND2 U210 ( .A(n136), .B(n120), .Z(n122) );
  ND2 U211 ( .A(n127), .B(n122), .Z(n145) );
  NR2 U212 ( .A(n131), .B(n145), .Z(n146) );
  AO4 U213 ( .A(n146), .B(n221), .C(n132), .D(n145), .Z(n324) );
  ND2 U214 ( .A(n136), .B(n121), .Z(n128) );
  ND2 U215 ( .A(n122), .B(n128), .Z(n147) );
  NR2 U216 ( .A(n131), .B(n147), .Z(n148) );
  AO4 U217 ( .A(n148), .B(n222), .C(n132), .D(n147), .Z(n323) );
  ND2 U218 ( .A(n130), .B(n122), .Z(n149) );
  NR2 U219 ( .A(n131), .B(n149), .Z(n150) );
  AO4 U220 ( .A(n150), .B(n204), .C(n132), .D(n149), .Z(n322) );
  AO6 U221 ( .A(n126), .B(n201), .C(n125), .Z(n152) );
  NR2 U222 ( .A(n131), .B(n152), .Z(n151) );
  AO4 U223 ( .A(n152), .B(n132), .C(n151), .D(n205), .Z(n321) );
  ND2 U224 ( .A(n136), .B(n123), .Z(n124) );
  ND2 U225 ( .A(n127), .B(n124), .Z(n153) );
  NR2 U226 ( .A(n131), .B(n153), .Z(n154) );
  AO4 U227 ( .A(n154), .B(n206), .C(n132), .D(n153), .Z(n320) );
  ND2 U228 ( .A(n128), .B(n124), .Z(n155) );
  NR2 U229 ( .A(n131), .B(n155), .Z(n156) );
  AO4 U230 ( .A(n156), .B(n207), .C(n132), .D(n155), .Z(n319) );
  ND2 U231 ( .A(n130), .B(n124), .Z(n157) );
  NR2 U232 ( .A(n131), .B(n157), .Z(n158) );
  AO4 U233 ( .A(n158), .B(n208), .C(n132), .D(n157), .Z(n318) );
  AO7 U234 ( .A(n212), .B(n201), .C(n136), .Z(n129) );
  AO7 U235 ( .A(n126), .B(n125), .C(n129), .Z(n159) );
  NR2 U236 ( .A(n131), .B(n159), .Z(n160) );
  AO4 U237 ( .A(n160), .B(n209), .C(n132), .D(n159), .Z(n317) );
  ND2 U238 ( .A(n127), .B(n129), .Z(n161) );
  NR2 U239 ( .A(n131), .B(n161), .Z(n162) );
  AO4 U240 ( .A(n162), .B(n223), .C(n132), .D(n161), .Z(n316) );
  ND2 U241 ( .A(n128), .B(n129), .Z(n163) );
  NR2 U242 ( .A(n131), .B(n163), .Z(n164) );
  AO4 U243 ( .A(n164), .B(n224), .C(n132), .D(n163), .Z(n315) );
  ND2 U244 ( .A(n130), .B(n129), .Z(n166) );
  NR2 U245 ( .A(n131), .B(n166), .Z(n167) );
  AO4 U246 ( .A(n167), .B(n225), .C(n132), .D(n166), .Z(n314) );
  AO4 U247 ( .A(n135), .B(n216), .C(n134), .D(n133), .Z(n313) );
  ND2 U248 ( .A(n136), .B(PSLVERR), .Z(n165) );
  AO4 U249 ( .A(n138), .B(n165), .C(n137), .D(n226), .Z(n312) );
  AO4 U250 ( .A(n140), .B(n165), .C(n139), .D(n227), .Z(n311) );
  AO4 U251 ( .A(n142), .B(n228), .C(n141), .D(n165), .Z(n310) );
  AO4 U252 ( .A(n144), .B(n165), .C(n143), .D(n229), .Z(n309) );
  AO4 U253 ( .A(n146), .B(n230), .C(n145), .D(n165), .Z(n308) );
  AO4 U254 ( .A(n148), .B(n231), .C(n147), .D(n165), .Z(n307) );
  AO4 U255 ( .A(n150), .B(n232), .C(n149), .D(n165), .Z(n306) );
  AO4 U256 ( .A(n152), .B(n165), .C(n151), .D(n233), .Z(n305) );
  AO4 U257 ( .A(n154), .B(n234), .C(n153), .D(n165), .Z(n304) );
  AO4 U258 ( .A(n156), .B(n235), .C(n155), .D(n165), .Z(n303) );
  AO4 U259 ( .A(n158), .B(n236), .C(n157), .D(n165), .Z(n302) );
  AO4 U260 ( .A(n160), .B(n237), .C(n159), .D(n165), .Z(n301) );
  AO4 U261 ( .A(n162), .B(n238), .C(n161), .D(n165), .Z(n300) );
  AO4 U262 ( .A(n164), .B(n239), .C(n163), .D(n165), .Z(n299) );
  AO4 U263 ( .A(n167), .B(n240), .C(n166), .D(n165), .Z(n298) );
  EO1 U264 ( .A(n168), .B(n203), .C(dec_err[0]), .D(n168), .Z(n297) );
  EO1 U265 ( .A(n168), .B(n217), .C(dec_err[1]), .D(n168), .Z(n296) );
  EO1 U266 ( .A(n168), .B(n218), .C(dec_err[2]), .D(n168), .Z(n295) );
  EO1 U267 ( .A(n168), .B(n219), .C(dec_err[3]), .D(n168), .Z(n294) );
  EO1 U268 ( .A(n168), .B(n220), .C(dec_err[4]), .D(n168), .Z(n293) );
  EO1 U269 ( .A(n168), .B(n221), .C(dec_err[5]), .D(n168), .Z(n292) );
  EO1 U270 ( .A(n168), .B(n222), .C(dec_err[6]), .D(n168), .Z(n291) );
  EO1 U271 ( .A(n168), .B(n204), .C(dec_err[7]), .D(n168), .Z(n290) );
  EO1 U272 ( .A(n168), .B(n205), .C(dec_err[8]), .D(n168), .Z(n289) );
  EO1 U273 ( .A(n168), .B(n206), .C(dec_err[9]), .D(n168), .Z(n288) );
  EO1 U274 ( .A(n168), .B(n207), .C(dec_err[10]), .D(n168), .Z(n287) );
  EO1 U275 ( .A(n168), .B(n208), .C(dec_err[11]), .D(n168), .Z(n286) );
  EO1 U276 ( .A(n168), .B(n209), .C(dec_err[12]), .D(n168), .Z(n285) );
  EO1 U277 ( .A(n168), .B(n223), .C(dec_err[13]), .D(n168), .Z(n284) );
  EO1 U278 ( .A(n168), .B(n224), .C(dec_err[14]), .D(n168), .Z(n283) );
  EO1 U279 ( .A(n168), .B(n225), .C(dec_err[15]), .D(n168), .Z(n282) );
  EO1 U280 ( .A(n168), .B(n226), .C(pslverr[1]), .D(n168), .Z(n281) );
  EO1 U281 ( .A(n168), .B(n227), .C(pslverr[2]), .D(n168), .Z(n280) );
  EO1 U282 ( .A(n168), .B(n228), .C(pslverr[3]), .D(n168), .Z(n279) );
  EO1 U283 ( .A(n168), .B(n229), .C(pslverr[4]), .D(n168), .Z(n278) );
  EO1 U284 ( .A(n168), .B(n230), .C(pslverr[5]), .D(n168), .Z(n277) );
  EO1 U285 ( .A(n168), .B(n231), .C(pslverr[6]), .D(n168), .Z(n276) );
  EO1 U286 ( .A(n168), .B(n232), .C(pslverr[7]), .D(n168), .Z(n275) );
  EO1 U287 ( .A(n168), .B(n233), .C(pslverr[8]), .D(n168), .Z(n274) );
  EO1 U288 ( .A(n168), .B(n234), .C(pslverr[9]), .D(n168), .Z(n273) );
  EO1 U289 ( .A(n168), .B(n235), .C(pslverr[10]), .D(n168), .Z(n272) );
  EO1 U290 ( .A(n168), .B(n236), .C(pslverr[11]), .D(n168), .Z(n271) );
  EO1 U291 ( .A(n168), .B(n237), .C(pslverr[12]), .D(n168), .Z(n270) );
  EO1 U292 ( .A(n168), .B(n238), .C(pslverr[13]), .D(n168), .Z(n269) );
  EO1 U293 ( .A(n168), .B(n239), .C(pslverr[14]), .D(n168), .Z(n268) );
  EO1 U294 ( .A(n168), .B(n240), .C(pslverr[15]), .D(n168), .Z(n267) );
  NR2 U295 ( .A(araddr_ctrl[39]), .B(n214), .Z(n172) );
  AO4 U296 ( .A(n211), .B(araddr_ctrl[37]), .C(n202), .D(araddr_ctrl[38]), .Z(
        n173) );
  AO2 U297 ( .A(araddr_ctrl[39]), .B(n214), .C(araddr_ctrl[38]), .D(n202), .Z(
        n169) );
  IVP U298 ( .A(n169), .Z(n176) );
  NR2 U299 ( .A(n213), .B(araddr_ctrl[36]), .Z(n175) );
  ND2 U300 ( .A(araddr_ctrl[37]), .B(n211), .Z(n174) );
  IVP U301 ( .A(n174), .Z(n170) );
  OR4P U302 ( .A(n173), .B(n176), .C(n175), .D(n170), .Z(n171) );
  AO1P U303 ( .A(araddr_ctrl[36]), .B(n213), .C(n172), .D(n171), .Z(
        rdata_serr[38]) );
  AO6 U304 ( .A(n175), .B(n174), .C(n173), .Z(n177) );
  AO4 U305 ( .A(araddr_ctrl[39]), .B(n214), .C(n177), .D(n176), .Z(n178) );
  NR2 U306 ( .A(rdata_wen), .B(n178), .Z(n181) );
  NR2 U307 ( .A(n181), .B(n213), .Z(n182) );
  NR2 U308 ( .A(rdata_serr[38]), .B(n178), .Z(n180) );
  AO6 U309 ( .A(n180), .B(rdata_wen), .C(r_count[0]), .Z(n179) );
  NR2 U310 ( .A(n182), .B(n179), .Z(n266) );
  NR2 U311 ( .A(n181), .B(n180), .Z(n186) );
  IVP U312 ( .A(n182), .Z(n188) );
  NR2 U313 ( .A(n211), .B(n188), .Z(n187) );
  IVP U314 ( .A(n187), .Z(n185) );
  NR2 U315 ( .A(n202), .B(n185), .Z(n184) );
  NR2 U316 ( .A(r_count[3]), .B(n184), .Z(n183) );
  NR2 U317 ( .A(n186), .B(n183), .Z(n265) );
  AO1P U318 ( .A(n202), .B(n185), .C(n184), .D(n186), .Z(n264) );
  AO1P U319 ( .A(n211), .B(n188), .C(n187), .D(n186), .Z(n263) );
  ND2 U320 ( .A(n190), .B(n189), .Z(PENABLE) );
  IVP U321 ( .A(wdata_strb[36]), .Z(n197) );
  ND2 U322 ( .A(wr_resp_id_2_axi[3]), .B(n197), .Z(n192) );
  ND2 U323 ( .A(wdata_strb[36]), .B(awaddr_ctrl[3]), .Z(n191) );
  ND2 U324 ( .A(n192), .B(n191), .Z(n262) );
  ND2 U325 ( .A(wr_resp_id_2_axi[2]), .B(n197), .Z(n194) );
  ND2 U326 ( .A(wdata_strb[36]), .B(awaddr_ctrl[2]), .Z(n193) );
  ND2 U327 ( .A(n194), .B(n193), .Z(n261) );
  ND2 U328 ( .A(wr_resp_id_2_axi[1]), .B(n197), .Z(n196) );
  ND2 U329 ( .A(wdata_strb[36]), .B(awaddr_ctrl[1]), .Z(n195) );
  ND2 U330 ( .A(n196), .B(n195), .Z(n260) );
  ND2 U331 ( .A(wr_resp_id_2_axi[0]), .B(n197), .Z(n199) );
  ND2 U332 ( .A(wdata_strb[36]), .B(awaddr_ctrl[0]), .Z(n198) );
  ND2 U333 ( .A(n199), .B(n198), .Z(n259) );
endmodule


module apb_slave_selector ( PSELx, PWRITE, PENABLE, PPROT, PADDR, PWDATA, 
        PSTRB, PSLVERR, PREADY, PRDATA, psel, pwrite, penable, pprot, paddr, 
        pwdata, pstrb, pslverr, pready, prdata_0, prdata_1, prdata_2, prdata_3, 
        prdata_4, prdata_5, prdata_6, prdata_7, prdata_8, prdata_9, prdata_10, 
        decode_err_BAR );
  input [2:0] PPROT;
  input [31:0] PADDR;
  input [31:0] PWDATA;
  input [3:0] PSTRB;
  output [31:0] PRDATA;
  output [10:0] psel;
  output [2:0] pprot;
  output [31:0] paddr;
  output [31:0] pwdata;
  output [3:0] pstrb;
  input [10:0] pslverr;
  input [10:0] pready;
  input [31:0] prdata_0;
  input [31:0] prdata_1;
  input [31:0] prdata_2;
  input [31:0] prdata_3;
  input [31:0] prdata_4;
  input [31:0] prdata_5;
  input [31:0] prdata_6;
  input [31:0] prdata_7;
  input [31:0] prdata_8;
  input [31:0] prdata_9;
  input [31:0] prdata_10;
  input PSELx, PWRITE, PENABLE;
  output PSLVERR, PREADY, pwrite, penable, decode_err_BAR;
  wire   n1, n2, n3, n4, n5, n6, n7, n8, n9, n10, n11, n12, n13, n14, n15, n16,
         n17, n18, n19, n20, n21, n22, n23, n24, n25, n26, n27, n28, n29, n30,
         n31, n32, n33, n34, n35, n36, n37, n38, n39, n40, n41, n42, n43, n44,
         n45, n46, n47, n48, n49, n50, n51, n52, n53, n54, n55, n56, n57, n58,
         n59, n60, n61, n62, n63, n64, n65, n66, n67, n68, n69, n70, n71, n72,
         n73, n74, n75, n76, n77, n78, n79, n80, n81, n82, n83, n84, n85, n86,
         n87, n88, n89, n90, n91, n92, n93, n94, n95, n96, n97, n98, n99, n100,
         n101, n102, n103, n104, n105, n106, n107, n108, n109, n110, n111,
         n112, n113, n114, n115, n116, n117, n118, n119, n120, n121, n122,
         n123, n124, n125, n126, n127, n128, n129, n130, n131, n132, n133,
         n134, n135, n136, n137, n138, n139, n140, n141, n142, n143, n144,
         n145, n146, n147, n148, n149, n150, n151, n152, n153, n154, n155,
         n156, n157, n158, n159, n160, n161, n162, n163, n164, n165, n166,
         n167, n168, n169, n170, n171, n172, n173, n174, n175, n176, n177,
         n178, n179, n180, n181, n182, n183, n184, n185, n186, n187, n188,
         n189, n190, n191, n192, n193, n194, n195, n196, n197, n198, n199,
         n200, n201, n202, n203, n204, n205, n206, n207, n208, n209, n210,
         n211, n212, n213, n214, n215, n216, n217, n218, n219, n220, n221,
         n222, n223, n224, n225, n226, n227, n228, n229, n230, n231, n232,
         n233, n234, n235, n236, n237, n238, n239, n240, n241, n242, n243,
         n244, n245, n246, n247, n248, n249, n250, n251, n252, n253, n254,
         n255, n256, n257, n258, n259, n260, n261, n262, n263, n264, n265,
         n266, n267, n268, n269;
  tri   [31:0] PWDATA;
  tri   [31:0] PRDATA;

  NR4 U3 ( .A(PADDR[31]), .B(PADDR[29]), .C(PADDR[28]), .D(PADDR[27]), .Z(n4)
         );
  NR4 U4 ( .A(PADDR[26]), .B(PADDR[25]), .C(PADDR[24]), .D(PADDR[23]), .Z(n3)
         );
  NR4 U5 ( .A(PADDR[22]), .B(PADDR[21]), .C(PADDR[20]), .D(PADDR[19]), .Z(n2)
         );
  IVP U6 ( .A(PADDR[30]), .Z(n31) );
  NR4 U7 ( .A(PADDR[18]), .B(PADDR[17]), .C(PADDR[16]), .D(n31), .Z(n1) );
  AN4P U8 ( .A(n4), .B(n3), .C(n2), .D(n1), .Z(n17) );
  ND2 U9 ( .A(n17), .B(PSELx), .Z(n5) );
  NR2 U10 ( .A(PADDR[15]), .B(n5), .Z(n6) );
  IVP U11 ( .A(PADDR[12]), .Z(n28) );
  ND2 U12 ( .A(n6), .B(n28), .Z(n10) );
  IVP U13 ( .A(PADDR[14]), .Z(n30) );
  ND2 U14 ( .A(PADDR[13]), .B(n30), .Z(n13) );
  NR2 U15 ( .A(n10), .B(n13), .Z(psel[2]) );
  IVP U16 ( .A(PADDR[13]), .Z(n29) );
  ND2 U17 ( .A(n30), .B(n29), .Z(n9) );
  ND2 U18 ( .A(PADDR[12]), .B(n6), .Z(n14) );
  NR2 U19 ( .A(n9), .B(n14), .Z(psel[1]) );
  ND2 U20 ( .A(PADDR[14]), .B(n29), .Z(n7) );
  NR2 U21 ( .A(n7), .B(n14), .Z(psel[5]) );
  ND2 U22 ( .A(PADDR[14]), .B(PADDR[13]), .Z(n8) );
  NR2 U23 ( .A(n10), .B(n8), .Z(psel[6]) );
  NR2 U24 ( .A(n10), .B(n7), .Z(psel[4]) );
  NR2 U25 ( .A(n8), .B(n14), .Z(psel[7]) );
  NR2 U26 ( .A(n10), .B(n9), .Z(psel[0]) );
  ND4 U27 ( .A(PSELx), .B(n17), .C(PADDR[15]), .D(n30), .Z(n12) );
  OR2P U28 ( .A(n12), .B(PADDR[13]), .Z(n11) );
  NR2 U29 ( .A(n28), .B(n11), .Z(psel[9]) );
  NR2 U30 ( .A(PADDR[12]), .B(n11), .Z(psel[8]) );
  NR3 U31 ( .A(PADDR[12]), .B(n29), .C(n12), .Z(psel[10]) );
  NR2 U32 ( .A(n14), .B(n13), .Z(psel[3]) );
  AO7 U33 ( .A(n28), .B(n29), .C(n30), .Z(n15) );
  ND2 U34 ( .A(PADDR[15]), .B(n15), .Z(n16) );
  ND2 U35 ( .A(n17), .B(n16), .Z(n18) );
  AN2P U36 ( .A(PSELx), .B(n18), .Z(n32) );
  IVP U37 ( .A(n32), .Z(decode_err_BAR) );
  AO2 U38 ( .A(psel[2]), .B(pready[2]), .C(psel[1]), .D(pready[1]), .Z(n27) );
  AO2 U39 ( .A(psel[5]), .B(pready[5]), .C(psel[6]), .D(pready[6]), .Z(n26) );
  AO2 U40 ( .A(psel[4]), .B(pready[4]), .C(psel[7]), .D(pready[7]), .Z(n25) );
  ND2 U41 ( .A(pready[9]), .B(psel[9]), .Z(n20) );
  ND2 U42 ( .A(pready[8]), .B(psel[8]), .Z(n19) );
  ND2 U43 ( .A(n20), .B(n19), .Z(n23) );
  AO2 U44 ( .A(psel[10]), .B(pready[10]), .C(psel[3]), .D(pready[3]), .Z(n21)
         );
  ND2 U45 ( .A(n21), .B(decode_err_BAR), .Z(n22) );
  AO1P U46 ( .A(psel[0]), .B(pready[0]), .C(n23), .D(n22), .Z(n24) );
  ND4 U47 ( .A(n27), .B(n26), .C(n25), .D(n24), .Z(PREADY) );
  IVP U48 ( .A(PWRITE), .Z(n266) );
  NR2 U49 ( .A(n32), .B(n266), .Z(pwrite) );
  AN2P U50 ( .A(PADDR[0]), .B(decode_err_BAR), .Z(paddr[0]) );
  AN2P U51 ( .A(PADDR[1]), .B(decode_err_BAR), .Z(paddr[1]) );
  AN2P U52 ( .A(PADDR[2]), .B(decode_err_BAR), .Z(paddr[2]) );
  AN2P U53 ( .A(PADDR[3]), .B(decode_err_BAR), .Z(paddr[3]) );
  AN2P U54 ( .A(PADDR[4]), .B(decode_err_BAR), .Z(paddr[4]) );
  AN2P U55 ( .A(PADDR[5]), .B(decode_err_BAR), .Z(paddr[5]) );
  AN2P U56 ( .A(PADDR[6]), .B(decode_err_BAR), .Z(paddr[6]) );
  AN2P U57 ( .A(PADDR[7]), .B(decode_err_BAR), .Z(paddr[7]) );
  AN2P U58 ( .A(PADDR[8]), .B(decode_err_BAR), .Z(paddr[8]) );
  AN2P U59 ( .A(PADDR[9]), .B(decode_err_BAR), .Z(paddr[9]) );
  AN2P U60 ( .A(PADDR[10]), .B(decode_err_BAR), .Z(paddr[10]) );
  AN2P U61 ( .A(PADDR[11]), .B(decode_err_BAR), .Z(paddr[11]) );
  NR2 U62 ( .A(n32), .B(n28), .Z(paddr[12]) );
  NR2 U63 ( .A(n32), .B(n29), .Z(paddr[13]) );
  NR2 U64 ( .A(n32), .B(n30), .Z(paddr[14]) );
  AN2P U65 ( .A(decode_err_BAR), .B(PADDR[15]), .Z(paddr[15]) );
  AN2P U66 ( .A(decode_err_BAR), .B(PADDR[16]), .Z(paddr[16]) );
  AN2P U67 ( .A(decode_err_BAR), .B(PADDR[17]), .Z(paddr[17]) );
  AN2P U68 ( .A(decode_err_BAR), .B(PADDR[18]), .Z(paddr[18]) );
  AN2P U69 ( .A(decode_err_BAR), .B(PADDR[19]), .Z(paddr[19]) );
  AN2P U70 ( .A(decode_err_BAR), .B(PADDR[20]), .Z(paddr[20]) );
  AN2P U71 ( .A(decode_err_BAR), .B(PADDR[21]), .Z(paddr[21]) );
  AN2P U72 ( .A(decode_err_BAR), .B(PADDR[22]), .Z(paddr[22]) );
  AN2P U73 ( .A(decode_err_BAR), .B(PADDR[23]), .Z(paddr[23]) );
  AN2P U74 ( .A(decode_err_BAR), .B(PADDR[24]), .Z(paddr[24]) );
  AN2P U75 ( .A(decode_err_BAR), .B(PADDR[25]), .Z(paddr[25]) );
  AN2P U76 ( .A(decode_err_BAR), .B(PADDR[26]), .Z(paddr[26]) );
  AN2P U77 ( .A(decode_err_BAR), .B(PADDR[27]), .Z(paddr[27]) );
  AN2P U78 ( .A(decode_err_BAR), .B(PADDR[28]), .Z(paddr[28]) );
  AN2P U79 ( .A(decode_err_BAR), .B(PADDR[29]), .Z(paddr[29]) );
  NR2 U80 ( .A(n32), .B(n31), .Z(paddr[30]) );
  AN2P U81 ( .A(decode_err_BAR), .B(PADDR[31]), .Z(paddr[31]) );
  AN2P U82 ( .A(PENABLE), .B(decode_err_BAR), .Z(penable) );
  AN2P U83 ( .A(PPROT[0]), .B(decode_err_BAR), .Z(pprot[0]) );
  AN2P U84 ( .A(PPROT[1]), .B(decode_err_BAR), .Z(pprot[1]) );
  AN2P U85 ( .A(PPROT[2]), .B(decode_err_BAR), .Z(pprot[2]) );
  AN2P U86 ( .A(PSTRB[0]), .B(decode_err_BAR), .Z(pstrb[0]) );
  AN2P U87 ( .A(PSTRB[1]), .B(decode_err_BAR), .Z(pstrb[1]) );
  AN2P U88 ( .A(PSTRB[2]), .B(decode_err_BAR), .Z(pstrb[2]) );
  AN2P U89 ( .A(PSTRB[3]), .B(decode_err_BAR), .Z(pstrb[3]) );
  AN2P U90 ( .A(PWDATA[0]), .B(decode_err_BAR), .Z(pwdata[0]) );
  AN2P U91 ( .A(PWDATA[1]), .B(decode_err_BAR), .Z(pwdata[1]) );
  AN2P U92 ( .A(PWDATA[2]), .B(decode_err_BAR), .Z(pwdata[2]) );
  AN2P U93 ( .A(PWDATA[3]), .B(decode_err_BAR), .Z(pwdata[3]) );
  AN2P U94 ( .A(PWDATA[4]), .B(decode_err_BAR), .Z(pwdata[4]) );
  AN2P U95 ( .A(PWDATA[5]), .B(decode_err_BAR), .Z(pwdata[5]) );
  AN2P U96 ( .A(PWDATA[6]), .B(decode_err_BAR), .Z(pwdata[6]) );
  AN2P U97 ( .A(PWDATA[7]), .B(decode_err_BAR), .Z(pwdata[7]) );
  AN2P U98 ( .A(PWDATA[8]), .B(decode_err_BAR), .Z(pwdata[8]) );
  AN2P U99 ( .A(PWDATA[9]), .B(decode_err_BAR), .Z(pwdata[9]) );
  AN2P U100 ( .A(PWDATA[10]), .B(decode_err_BAR), .Z(pwdata[10]) );
  AN2P U101 ( .A(PWDATA[11]), .B(decode_err_BAR), .Z(pwdata[11]) );
  AN2P U102 ( .A(PWDATA[12]), .B(decode_err_BAR), .Z(pwdata[12]) );
  AN2P U103 ( .A(PWDATA[13]), .B(decode_err_BAR), .Z(pwdata[13]) );
  AN2P U104 ( .A(PWDATA[14]), .B(decode_err_BAR), .Z(pwdata[14]) );
  AN2P U105 ( .A(PWDATA[15]), .B(decode_err_BAR), .Z(pwdata[15]) );
  AN2P U106 ( .A(PWDATA[16]), .B(decode_err_BAR), .Z(pwdata[16]) );
  AN2P U107 ( .A(PWDATA[17]), .B(decode_err_BAR), .Z(pwdata[17]) );
  AN2P U108 ( .A(PWDATA[18]), .B(decode_err_BAR), .Z(pwdata[18]) );
  AN2P U109 ( .A(PWDATA[19]), .B(decode_err_BAR), .Z(pwdata[19]) );
  AN2P U110 ( .A(PWDATA[20]), .B(decode_err_BAR), .Z(pwdata[20]) );
  AN2P U111 ( .A(PWDATA[21]), .B(decode_err_BAR), .Z(pwdata[21]) );
  AN2P U112 ( .A(PWDATA[22]), .B(decode_err_BAR), .Z(pwdata[22]) );
  AN2P U113 ( .A(PWDATA[23]), .B(decode_err_BAR), .Z(pwdata[23]) );
  AN2P U114 ( .A(PWDATA[24]), .B(decode_err_BAR), .Z(pwdata[24]) );
  AN2P U115 ( .A(PWDATA[25]), .B(decode_err_BAR), .Z(pwdata[25]) );
  AN2P U116 ( .A(PWDATA[26]), .B(decode_err_BAR), .Z(pwdata[26]) );
  AN2P U117 ( .A(PWDATA[27]), .B(decode_err_BAR), .Z(pwdata[27]) );
  AN2P U118 ( .A(PWDATA[28]), .B(decode_err_BAR), .Z(pwdata[28]) );
  AN2P U119 ( .A(PWDATA[29]), .B(decode_err_BAR), .Z(pwdata[29]) );
  AN2P U120 ( .A(PWDATA[30]), .B(decode_err_BAR), .Z(pwdata[30]) );
  AN2P U121 ( .A(PWDATA[31]), .B(decode_err_BAR), .Z(pwdata[31]) );
  AO2 U122 ( .A(psel[5]), .B(pslverr[5]), .C(psel[2]), .D(pslverr[2]), .Z(n41)
         );
  AO2 U123 ( .A(psel[1]), .B(pslverr[1]), .C(psel[6]), .D(pslverr[6]), .Z(n40)
         );
  AO2 U124 ( .A(psel[4]), .B(pslverr[4]), .C(psel[3]), .D(pslverr[3]), .Z(n39)
         );
  ND2 U125 ( .A(pslverr[9]), .B(psel[9]), .Z(n34) );
  ND2 U126 ( .A(pslverr[8]), .B(psel[8]), .Z(n33) );
  ND2 U127 ( .A(n34), .B(n33), .Z(n37) );
  AO2 U128 ( .A(psel[10]), .B(pslverr[10]), .C(psel[7]), .D(pslverr[7]), .Z(
        n35) );
  ND2 U129 ( .A(n35), .B(decode_err_BAR), .Z(n36) );
  AO1P U130 ( .A(psel[0]), .B(pslverr[0]), .C(n37), .D(n36), .Z(n38) );
  ND4 U131 ( .A(n41), .B(n40), .C(n39), .D(n38), .Z(PSLVERR) );
  AN2P U132 ( .A(n266), .B(psel[1]), .Z(n260) );
  AN2P U133 ( .A(n266), .B(psel[6]), .Z(n259) );
  AO2 U134 ( .A(n260), .B(prdata_1[0]), .C(n259), .D(prdata_6[0]), .Z(n48) );
  AN2P U135 ( .A(n266), .B(psel[9]), .Z(n267) );
  AO2 U136 ( .A(psel[0]), .B(prdata_0[0]), .C(psel[10]), .D(prdata_10[0]), .Z(
        n45) );
  AO2 U137 ( .A(psel[4]), .B(prdata_4[0]), .C(psel[7]), .D(prdata_7[0]), .Z(
        n44) );
  AO2 U138 ( .A(psel[3]), .B(prdata_3[0]), .C(psel[5]), .D(prdata_5[0]), .Z(
        n43) );
  AO2 U139 ( .A(psel[8]), .B(prdata_8[0]), .C(psel[2]), .D(prdata_2[0]), .Z(
        n42) );
  ND4 U140 ( .A(n45), .B(n44), .C(n43), .D(n42), .Z(n46) );
  AO2 U141 ( .A(prdata_9[0]), .B(n267), .C(n266), .D(n46), .Z(n47) );
  ND2 U142 ( .A(n48), .B(n47), .Z(PRDATA[0]) );
  AO2 U143 ( .A(n260), .B(prdata_1[1]), .C(n259), .D(prdata_6[1]), .Z(n55) );
  AO2 U144 ( .A(psel[0]), .B(prdata_0[1]), .C(psel[10]), .D(prdata_10[1]), .Z(
        n52) );
  AO2 U145 ( .A(psel[4]), .B(prdata_4[1]), .C(psel[7]), .D(prdata_7[1]), .Z(
        n51) );
  AO2 U146 ( .A(psel[3]), .B(prdata_3[1]), .C(psel[5]), .D(prdata_5[1]), .Z(
        n50) );
  AO2 U147 ( .A(psel[8]), .B(prdata_8[1]), .C(psel[2]), .D(prdata_2[1]), .Z(
        n49) );
  ND4 U148 ( .A(n52), .B(n51), .C(n50), .D(n49), .Z(n53) );
  AO2 U149 ( .A(prdata_9[1]), .B(n267), .C(n266), .D(n53), .Z(n54) );
  ND2 U150 ( .A(n55), .B(n54), .Z(PRDATA[1]) );
  AO2 U151 ( .A(n260), .B(prdata_1[2]), .C(n259), .D(prdata_6[2]), .Z(n62) );
  AO2 U152 ( .A(psel[0]), .B(prdata_0[2]), .C(psel[10]), .D(prdata_10[2]), .Z(
        n59) );
  AO2 U153 ( .A(psel[4]), .B(prdata_4[2]), .C(psel[7]), .D(prdata_7[2]), .Z(
        n58) );
  AO2 U154 ( .A(psel[3]), .B(prdata_3[2]), .C(psel[5]), .D(prdata_5[2]), .Z(
        n57) );
  AO2 U155 ( .A(psel[8]), .B(prdata_8[2]), .C(psel[2]), .D(prdata_2[2]), .Z(
        n56) );
  ND4 U156 ( .A(n59), .B(n58), .C(n57), .D(n56), .Z(n60) );
  AO2 U157 ( .A(prdata_9[2]), .B(n267), .C(n266), .D(n60), .Z(n61) );
  ND2 U158 ( .A(n62), .B(n61), .Z(PRDATA[2]) );
  AO2 U159 ( .A(n260), .B(prdata_1[3]), .C(n259), .D(prdata_6[3]), .Z(n69) );
  AO2 U160 ( .A(psel[0]), .B(prdata_0[3]), .C(psel[10]), .D(prdata_10[3]), .Z(
        n66) );
  AO2 U161 ( .A(psel[4]), .B(prdata_4[3]), .C(psel[7]), .D(prdata_7[3]), .Z(
        n65) );
  AO2 U162 ( .A(psel[3]), .B(prdata_3[3]), .C(psel[5]), .D(prdata_5[3]), .Z(
        n64) );
  AO2 U163 ( .A(psel[8]), .B(prdata_8[3]), .C(psel[2]), .D(prdata_2[3]), .Z(
        n63) );
  ND4 U164 ( .A(n66), .B(n65), .C(n64), .D(n63), .Z(n67) );
  AO2 U165 ( .A(prdata_9[3]), .B(n267), .C(n266), .D(n67), .Z(n68) );
  ND2 U166 ( .A(n69), .B(n68), .Z(PRDATA[3]) );
  AO2 U167 ( .A(n260), .B(prdata_1[4]), .C(n259), .D(prdata_6[4]), .Z(n76) );
  AO2 U168 ( .A(psel[0]), .B(prdata_0[4]), .C(psel[10]), .D(prdata_10[4]), .Z(
        n73) );
  AO2 U169 ( .A(psel[4]), .B(prdata_4[4]), .C(psel[7]), .D(prdata_7[4]), .Z(
        n72) );
  AO2 U170 ( .A(psel[3]), .B(prdata_3[4]), .C(psel[5]), .D(prdata_5[4]), .Z(
        n71) );
  AO2 U171 ( .A(psel[8]), .B(prdata_8[4]), .C(psel[2]), .D(prdata_2[4]), .Z(
        n70) );
  ND4 U172 ( .A(n73), .B(n72), .C(n71), .D(n70), .Z(n74) );
  AO2 U173 ( .A(prdata_9[4]), .B(n267), .C(n266), .D(n74), .Z(n75) );
  ND2 U174 ( .A(n76), .B(n75), .Z(PRDATA[4]) );
  AO2 U175 ( .A(n260), .B(prdata_1[5]), .C(n259), .D(prdata_6[5]), .Z(n83) );
  AO2 U176 ( .A(psel[0]), .B(prdata_0[5]), .C(psel[10]), .D(prdata_10[5]), .Z(
        n80) );
  AO2 U177 ( .A(psel[4]), .B(prdata_4[5]), .C(psel[7]), .D(prdata_7[5]), .Z(
        n79) );
  AO2 U178 ( .A(psel[3]), .B(prdata_3[5]), .C(psel[5]), .D(prdata_5[5]), .Z(
        n78) );
  AO2 U179 ( .A(psel[8]), .B(prdata_8[5]), .C(psel[2]), .D(prdata_2[5]), .Z(
        n77) );
  ND4 U180 ( .A(n80), .B(n79), .C(n78), .D(n77), .Z(n81) );
  AO2 U181 ( .A(prdata_9[5]), .B(n267), .C(n266), .D(n81), .Z(n82) );
  ND2 U182 ( .A(n83), .B(n82), .Z(PRDATA[5]) );
  AO2 U183 ( .A(n260), .B(prdata_1[6]), .C(n259), .D(prdata_6[6]), .Z(n90) );
  AO2 U184 ( .A(psel[0]), .B(prdata_0[6]), .C(psel[10]), .D(prdata_10[6]), .Z(
        n87) );
  AO2 U185 ( .A(psel[4]), .B(prdata_4[6]), .C(psel[7]), .D(prdata_7[6]), .Z(
        n86) );
  AO2 U186 ( .A(psel[3]), .B(prdata_3[6]), .C(psel[5]), .D(prdata_5[6]), .Z(
        n85) );
  AO2 U187 ( .A(psel[8]), .B(prdata_8[6]), .C(psel[2]), .D(prdata_2[6]), .Z(
        n84) );
  ND4 U188 ( .A(n87), .B(n86), .C(n85), .D(n84), .Z(n88) );
  AO2 U189 ( .A(prdata_9[6]), .B(n267), .C(n266), .D(n88), .Z(n89) );
  ND2 U190 ( .A(n90), .B(n89), .Z(PRDATA[6]) );
  AO2 U191 ( .A(n260), .B(prdata_1[7]), .C(n259), .D(prdata_6[7]), .Z(n97) );
  AO2 U192 ( .A(psel[0]), .B(prdata_0[7]), .C(psel[10]), .D(prdata_10[7]), .Z(
        n94) );
  AO2 U193 ( .A(psel[4]), .B(prdata_4[7]), .C(psel[7]), .D(prdata_7[7]), .Z(
        n93) );
  AO2 U194 ( .A(psel[3]), .B(prdata_3[7]), .C(psel[5]), .D(prdata_5[7]), .Z(
        n92) );
  AO2 U195 ( .A(psel[8]), .B(prdata_8[7]), .C(psel[2]), .D(prdata_2[7]), .Z(
        n91) );
  ND4 U196 ( .A(n94), .B(n93), .C(n92), .D(n91), .Z(n95) );
  AO2 U197 ( .A(prdata_9[7]), .B(n267), .C(n266), .D(n95), .Z(n96) );
  ND2 U198 ( .A(n97), .B(n96), .Z(PRDATA[7]) );
  AO2 U199 ( .A(n260), .B(prdata_1[8]), .C(n259), .D(prdata_6[8]), .Z(n104) );
  AO2 U200 ( .A(psel[0]), .B(prdata_0[8]), .C(psel[10]), .D(prdata_10[8]), .Z(
        n101) );
  AO2 U201 ( .A(psel[4]), .B(prdata_4[8]), .C(psel[7]), .D(prdata_7[8]), .Z(
        n100) );
  AO2 U202 ( .A(psel[3]), .B(prdata_3[8]), .C(psel[5]), .D(prdata_5[8]), .Z(
        n99) );
  AO2 U203 ( .A(psel[8]), .B(prdata_8[8]), .C(psel[2]), .D(prdata_2[8]), .Z(
        n98) );
  ND4 U204 ( .A(n101), .B(n100), .C(n99), .D(n98), .Z(n102) );
  AO2 U205 ( .A(prdata_9[8]), .B(n267), .C(n266), .D(n102), .Z(n103) );
  ND2 U206 ( .A(n104), .B(n103), .Z(PRDATA[8]) );
  AO2 U207 ( .A(n260), .B(prdata_1[9]), .C(n259), .D(prdata_6[9]), .Z(n111) );
  AO2 U208 ( .A(psel[0]), .B(prdata_0[9]), .C(psel[10]), .D(prdata_10[9]), .Z(
        n108) );
  AO2 U209 ( .A(psel[4]), .B(prdata_4[9]), .C(psel[7]), .D(prdata_7[9]), .Z(
        n107) );
  AO2 U210 ( .A(psel[3]), .B(prdata_3[9]), .C(psel[5]), .D(prdata_5[9]), .Z(
        n106) );
  AO2 U211 ( .A(psel[8]), .B(prdata_8[9]), .C(psel[2]), .D(prdata_2[9]), .Z(
        n105) );
  ND4 U212 ( .A(n108), .B(n107), .C(n106), .D(n105), .Z(n109) );
  AO2 U213 ( .A(prdata_9[9]), .B(n267), .C(n266), .D(n109), .Z(n110) );
  ND2 U214 ( .A(n111), .B(n110), .Z(PRDATA[9]) );
  AO2 U215 ( .A(n260), .B(prdata_1[10]), .C(n259), .D(prdata_6[10]), .Z(n118)
         );
  AO2 U216 ( .A(psel[0]), .B(prdata_0[10]), .C(psel[10]), .D(prdata_10[10]), 
        .Z(n115) );
  AO2 U217 ( .A(psel[4]), .B(prdata_4[10]), .C(psel[7]), .D(prdata_7[10]), .Z(
        n114) );
  AO2 U218 ( .A(psel[3]), .B(prdata_3[10]), .C(psel[5]), .D(prdata_5[10]), .Z(
        n113) );
  AO2 U219 ( .A(psel[8]), .B(prdata_8[10]), .C(psel[2]), .D(prdata_2[10]), .Z(
        n112) );
  ND4 U220 ( .A(n115), .B(n114), .C(n113), .D(n112), .Z(n116) );
  AO2 U221 ( .A(prdata_9[10]), .B(n267), .C(n266), .D(n116), .Z(n117) );
  ND2 U222 ( .A(n118), .B(n117), .Z(PRDATA[10]) );
  AO2 U223 ( .A(n260), .B(prdata_1[11]), .C(n259), .D(prdata_6[11]), .Z(n125)
         );
  AO2 U224 ( .A(psel[0]), .B(prdata_0[11]), .C(psel[10]), .D(prdata_10[11]), 
        .Z(n122) );
  AO2 U225 ( .A(psel[4]), .B(prdata_4[11]), .C(psel[7]), .D(prdata_7[11]), .Z(
        n121) );
  AO2 U226 ( .A(psel[3]), .B(prdata_3[11]), .C(psel[5]), .D(prdata_5[11]), .Z(
        n120) );
  AO2 U227 ( .A(psel[8]), .B(prdata_8[11]), .C(psel[2]), .D(prdata_2[11]), .Z(
        n119) );
  ND4 U228 ( .A(n122), .B(n121), .C(n120), .D(n119), .Z(n123) );
  AO2 U229 ( .A(prdata_9[11]), .B(n267), .C(n266), .D(n123), .Z(n124) );
  ND2 U230 ( .A(n125), .B(n124), .Z(PRDATA[11]) );
  AO2 U231 ( .A(n260), .B(prdata_1[12]), .C(n259), .D(prdata_6[12]), .Z(n132)
         );
  AO2 U232 ( .A(psel[0]), .B(prdata_0[12]), .C(psel[10]), .D(prdata_10[12]), 
        .Z(n129) );
  AO2 U233 ( .A(psel[4]), .B(prdata_4[12]), .C(psel[7]), .D(prdata_7[12]), .Z(
        n128) );
  AO2 U234 ( .A(psel[3]), .B(prdata_3[12]), .C(psel[5]), .D(prdata_5[12]), .Z(
        n127) );
  AO2 U235 ( .A(psel[8]), .B(prdata_8[12]), .C(psel[2]), .D(prdata_2[12]), .Z(
        n126) );
  ND4 U236 ( .A(n129), .B(n128), .C(n127), .D(n126), .Z(n130) );
  AO2 U237 ( .A(prdata_9[12]), .B(n267), .C(n266), .D(n130), .Z(n131) );
  ND2 U238 ( .A(n132), .B(n131), .Z(PRDATA[12]) );
  AO2 U239 ( .A(n260), .B(prdata_1[13]), .C(n259), .D(prdata_6[13]), .Z(n139)
         );
  AO2 U240 ( .A(psel[0]), .B(prdata_0[13]), .C(psel[10]), .D(prdata_10[13]), 
        .Z(n136) );
  AO2 U241 ( .A(psel[4]), .B(prdata_4[13]), .C(psel[7]), .D(prdata_7[13]), .Z(
        n135) );
  AO2 U242 ( .A(psel[3]), .B(prdata_3[13]), .C(psel[5]), .D(prdata_5[13]), .Z(
        n134) );
  AO2 U243 ( .A(psel[8]), .B(prdata_8[13]), .C(psel[2]), .D(prdata_2[13]), .Z(
        n133) );
  ND4 U244 ( .A(n136), .B(n135), .C(n134), .D(n133), .Z(n137) );
  AO2 U245 ( .A(prdata_9[13]), .B(n267), .C(n266), .D(n137), .Z(n138) );
  ND2 U246 ( .A(n139), .B(n138), .Z(PRDATA[13]) );
  AO2 U247 ( .A(n260), .B(prdata_1[14]), .C(n259), .D(prdata_6[14]), .Z(n146)
         );
  AO2 U248 ( .A(psel[0]), .B(prdata_0[14]), .C(psel[10]), .D(prdata_10[14]), 
        .Z(n143) );
  AO2 U249 ( .A(psel[4]), .B(prdata_4[14]), .C(psel[7]), .D(prdata_7[14]), .Z(
        n142) );
  AO2 U250 ( .A(psel[3]), .B(prdata_3[14]), .C(psel[5]), .D(prdata_5[14]), .Z(
        n141) );
  AO2 U251 ( .A(psel[8]), .B(prdata_8[14]), .C(psel[2]), .D(prdata_2[14]), .Z(
        n140) );
  ND4 U252 ( .A(n143), .B(n142), .C(n141), .D(n140), .Z(n144) );
  AO2 U253 ( .A(prdata_9[14]), .B(n267), .C(n266), .D(n144), .Z(n145) );
  ND2 U254 ( .A(n146), .B(n145), .Z(PRDATA[14]) );
  AO2 U255 ( .A(n260), .B(prdata_1[15]), .C(n259), .D(prdata_6[15]), .Z(n153)
         );
  AO2 U256 ( .A(psel[0]), .B(prdata_0[15]), .C(psel[10]), .D(prdata_10[15]), 
        .Z(n150) );
  AO2 U257 ( .A(psel[4]), .B(prdata_4[15]), .C(psel[7]), .D(prdata_7[15]), .Z(
        n149) );
  AO2 U258 ( .A(psel[3]), .B(prdata_3[15]), .C(psel[5]), .D(prdata_5[15]), .Z(
        n148) );
  AO2 U259 ( .A(psel[8]), .B(prdata_8[15]), .C(psel[2]), .D(prdata_2[15]), .Z(
        n147) );
  ND4 U260 ( .A(n150), .B(n149), .C(n148), .D(n147), .Z(n151) );
  AO2 U261 ( .A(prdata_9[15]), .B(n267), .C(n266), .D(n151), .Z(n152) );
  ND2 U262 ( .A(n153), .B(n152), .Z(PRDATA[15]) );
  AO2 U263 ( .A(n260), .B(prdata_1[16]), .C(n259), .D(prdata_6[16]), .Z(n160)
         );
  AO2 U264 ( .A(psel[0]), .B(prdata_0[16]), .C(psel[10]), .D(prdata_10[16]), 
        .Z(n157) );
  AO2 U265 ( .A(psel[4]), .B(prdata_4[16]), .C(psel[7]), .D(prdata_7[16]), .Z(
        n156) );
  AO2 U266 ( .A(psel[3]), .B(prdata_3[16]), .C(psel[5]), .D(prdata_5[16]), .Z(
        n155) );
  AO2 U267 ( .A(psel[8]), .B(prdata_8[16]), .C(psel[2]), .D(prdata_2[16]), .Z(
        n154) );
  ND4 U268 ( .A(n157), .B(n156), .C(n155), .D(n154), .Z(n158) );
  AO2 U269 ( .A(prdata_9[16]), .B(n267), .C(n266), .D(n158), .Z(n159) );
  ND2 U270 ( .A(n160), .B(n159), .Z(PRDATA[16]) );
  AO2 U271 ( .A(n260), .B(prdata_1[17]), .C(n259), .D(prdata_6[17]), .Z(n167)
         );
  AO2 U272 ( .A(psel[0]), .B(prdata_0[17]), .C(psel[10]), .D(prdata_10[17]), 
        .Z(n164) );
  AO2 U273 ( .A(psel[4]), .B(prdata_4[17]), .C(psel[7]), .D(prdata_7[17]), .Z(
        n163) );
  AO2 U274 ( .A(psel[3]), .B(prdata_3[17]), .C(psel[5]), .D(prdata_5[17]), .Z(
        n162) );
  AO2 U275 ( .A(psel[8]), .B(prdata_8[17]), .C(psel[2]), .D(prdata_2[17]), .Z(
        n161) );
  ND4 U276 ( .A(n164), .B(n163), .C(n162), .D(n161), .Z(n165) );
  AO2 U277 ( .A(prdata_9[17]), .B(n267), .C(n266), .D(n165), .Z(n166) );
  ND2 U278 ( .A(n167), .B(n166), .Z(PRDATA[17]) );
  AO2 U279 ( .A(n260), .B(prdata_1[18]), .C(n259), .D(prdata_6[18]), .Z(n174)
         );
  AO2 U280 ( .A(psel[0]), .B(prdata_0[18]), .C(psel[10]), .D(prdata_10[18]), 
        .Z(n171) );
  AO2 U281 ( .A(psel[4]), .B(prdata_4[18]), .C(psel[7]), .D(prdata_7[18]), .Z(
        n170) );
  AO2 U282 ( .A(psel[3]), .B(prdata_3[18]), .C(psel[5]), .D(prdata_5[18]), .Z(
        n169) );
  AO2 U283 ( .A(psel[8]), .B(prdata_8[18]), .C(psel[2]), .D(prdata_2[18]), .Z(
        n168) );
  ND4 U284 ( .A(n171), .B(n170), .C(n169), .D(n168), .Z(n172) );
  AO2 U285 ( .A(prdata_9[18]), .B(n267), .C(n266), .D(n172), .Z(n173) );
  ND2 U286 ( .A(n174), .B(n173), .Z(PRDATA[18]) );
  AO2 U287 ( .A(n260), .B(prdata_1[19]), .C(n259), .D(prdata_6[19]), .Z(n181)
         );
  AO2 U288 ( .A(psel[0]), .B(prdata_0[19]), .C(psel[10]), .D(prdata_10[19]), 
        .Z(n178) );
  AO2 U289 ( .A(psel[4]), .B(prdata_4[19]), .C(psel[7]), .D(prdata_7[19]), .Z(
        n177) );
  AO2 U290 ( .A(psel[3]), .B(prdata_3[19]), .C(psel[5]), .D(prdata_5[19]), .Z(
        n176) );
  AO2 U291 ( .A(psel[8]), .B(prdata_8[19]), .C(psel[2]), .D(prdata_2[19]), .Z(
        n175) );
  ND4 U292 ( .A(n178), .B(n177), .C(n176), .D(n175), .Z(n179) );
  AO2 U293 ( .A(prdata_9[19]), .B(n267), .C(n266), .D(n179), .Z(n180) );
  ND2 U294 ( .A(n181), .B(n180), .Z(PRDATA[19]) );
  AO2 U295 ( .A(n260), .B(prdata_1[20]), .C(n259), .D(prdata_6[20]), .Z(n188)
         );
  AO2 U296 ( .A(psel[0]), .B(prdata_0[20]), .C(psel[10]), .D(prdata_10[20]), 
        .Z(n185) );
  AO2 U297 ( .A(psel[4]), .B(prdata_4[20]), .C(psel[7]), .D(prdata_7[20]), .Z(
        n184) );
  AO2 U298 ( .A(psel[3]), .B(prdata_3[20]), .C(psel[5]), .D(prdata_5[20]), .Z(
        n183) );
  AO2 U299 ( .A(psel[8]), .B(prdata_8[20]), .C(psel[2]), .D(prdata_2[20]), .Z(
        n182) );
  ND4 U300 ( .A(n185), .B(n184), .C(n183), .D(n182), .Z(n186) );
  AO2 U301 ( .A(prdata_9[20]), .B(n267), .C(n266), .D(n186), .Z(n187) );
  ND2 U302 ( .A(n188), .B(n187), .Z(PRDATA[20]) );
  AO2 U303 ( .A(n260), .B(prdata_1[21]), .C(n259), .D(prdata_6[21]), .Z(n195)
         );
  AO2 U304 ( .A(psel[0]), .B(prdata_0[21]), .C(psel[10]), .D(prdata_10[21]), 
        .Z(n192) );
  AO2 U305 ( .A(psel[4]), .B(prdata_4[21]), .C(psel[7]), .D(prdata_7[21]), .Z(
        n191) );
  AO2 U306 ( .A(psel[3]), .B(prdata_3[21]), .C(psel[5]), .D(prdata_5[21]), .Z(
        n190) );
  AO2 U307 ( .A(psel[8]), .B(prdata_8[21]), .C(psel[2]), .D(prdata_2[21]), .Z(
        n189) );
  ND4 U308 ( .A(n192), .B(n191), .C(n190), .D(n189), .Z(n193) );
  AO2 U309 ( .A(prdata_9[21]), .B(n267), .C(n266), .D(n193), .Z(n194) );
  ND2 U310 ( .A(n195), .B(n194), .Z(PRDATA[21]) );
  AO2 U311 ( .A(n260), .B(prdata_1[22]), .C(n259), .D(prdata_6[22]), .Z(n202)
         );
  AO2 U312 ( .A(psel[0]), .B(prdata_0[22]), .C(psel[10]), .D(prdata_10[22]), 
        .Z(n199) );
  AO2 U313 ( .A(psel[4]), .B(prdata_4[22]), .C(psel[7]), .D(prdata_7[22]), .Z(
        n198) );
  AO2 U314 ( .A(psel[3]), .B(prdata_3[22]), .C(psel[5]), .D(prdata_5[22]), .Z(
        n197) );
  AO2 U315 ( .A(psel[8]), .B(prdata_8[22]), .C(psel[2]), .D(prdata_2[22]), .Z(
        n196) );
  ND4 U316 ( .A(n199), .B(n198), .C(n197), .D(n196), .Z(n200) );
  AO2 U317 ( .A(prdata_9[22]), .B(n267), .C(n266), .D(n200), .Z(n201) );
  ND2 U318 ( .A(n202), .B(n201), .Z(PRDATA[22]) );
  AO2 U319 ( .A(n260), .B(prdata_1[23]), .C(n259), .D(prdata_6[23]), .Z(n209)
         );
  AO2 U320 ( .A(psel[0]), .B(prdata_0[23]), .C(psel[10]), .D(prdata_10[23]), 
        .Z(n206) );
  AO2 U321 ( .A(psel[4]), .B(prdata_4[23]), .C(psel[7]), .D(prdata_7[23]), .Z(
        n205) );
  AO2 U322 ( .A(psel[3]), .B(prdata_3[23]), .C(psel[5]), .D(prdata_5[23]), .Z(
        n204) );
  AO2 U323 ( .A(psel[8]), .B(prdata_8[23]), .C(psel[2]), .D(prdata_2[23]), .Z(
        n203) );
  ND4 U324 ( .A(n206), .B(n205), .C(n204), .D(n203), .Z(n207) );
  AO2 U325 ( .A(prdata_9[23]), .B(n267), .C(n266), .D(n207), .Z(n208) );
  ND2 U326 ( .A(n209), .B(n208), .Z(PRDATA[23]) );
  AO2 U327 ( .A(n260), .B(prdata_1[24]), .C(n259), .D(prdata_6[24]), .Z(n216)
         );
  AO2 U328 ( .A(psel[0]), .B(prdata_0[24]), .C(psel[10]), .D(prdata_10[24]), 
        .Z(n213) );
  AO2 U329 ( .A(psel[4]), .B(prdata_4[24]), .C(psel[7]), .D(prdata_7[24]), .Z(
        n212) );
  AO2 U330 ( .A(psel[3]), .B(prdata_3[24]), .C(psel[5]), .D(prdata_5[24]), .Z(
        n211) );
  AO2 U331 ( .A(psel[8]), .B(prdata_8[24]), .C(psel[2]), .D(prdata_2[24]), .Z(
        n210) );
  ND4 U332 ( .A(n213), .B(n212), .C(n211), .D(n210), .Z(n214) );
  AO2 U333 ( .A(prdata_9[24]), .B(n267), .C(n266), .D(n214), .Z(n215) );
  ND2 U334 ( .A(n216), .B(n215), .Z(PRDATA[24]) );
  AO2 U335 ( .A(n260), .B(prdata_1[25]), .C(n259), .D(prdata_6[25]), .Z(n223)
         );
  AO2 U336 ( .A(psel[0]), .B(prdata_0[25]), .C(psel[10]), .D(prdata_10[25]), 
        .Z(n220) );
  AO2 U337 ( .A(psel[4]), .B(prdata_4[25]), .C(psel[7]), .D(prdata_7[25]), .Z(
        n219) );
  AO2 U338 ( .A(psel[3]), .B(prdata_3[25]), .C(psel[5]), .D(prdata_5[25]), .Z(
        n218) );
  AO2 U339 ( .A(psel[8]), .B(prdata_8[25]), .C(psel[2]), .D(prdata_2[25]), .Z(
        n217) );
  ND4 U340 ( .A(n220), .B(n219), .C(n218), .D(n217), .Z(n221) );
  AO2 U341 ( .A(prdata_9[25]), .B(n267), .C(n266), .D(n221), .Z(n222) );
  ND2 U342 ( .A(n223), .B(n222), .Z(PRDATA[25]) );
  AO2 U343 ( .A(n260), .B(prdata_1[26]), .C(n259), .D(prdata_6[26]), .Z(n230)
         );
  AO2 U344 ( .A(psel[0]), .B(prdata_0[26]), .C(psel[10]), .D(prdata_10[26]), 
        .Z(n227) );
  AO2 U345 ( .A(psel[4]), .B(prdata_4[26]), .C(psel[7]), .D(prdata_7[26]), .Z(
        n226) );
  AO2 U346 ( .A(psel[3]), .B(prdata_3[26]), .C(psel[5]), .D(prdata_5[26]), .Z(
        n225) );
  AO2 U347 ( .A(psel[8]), .B(prdata_8[26]), .C(psel[2]), .D(prdata_2[26]), .Z(
        n224) );
  ND4 U348 ( .A(n227), .B(n226), .C(n225), .D(n224), .Z(n228) );
  AO2 U349 ( .A(prdata_9[26]), .B(n267), .C(n266), .D(n228), .Z(n229) );
  ND2 U350 ( .A(n230), .B(n229), .Z(PRDATA[26]) );
  AO2 U351 ( .A(n260), .B(prdata_1[27]), .C(n259), .D(prdata_6[27]), .Z(n237)
         );
  AO2 U352 ( .A(psel[0]), .B(prdata_0[27]), .C(psel[10]), .D(prdata_10[27]), 
        .Z(n234) );
  AO2 U353 ( .A(psel[4]), .B(prdata_4[27]), .C(psel[7]), .D(prdata_7[27]), .Z(
        n233) );
  AO2 U354 ( .A(psel[3]), .B(prdata_3[27]), .C(psel[5]), .D(prdata_5[27]), .Z(
        n232) );
  AO2 U355 ( .A(psel[8]), .B(prdata_8[27]), .C(psel[2]), .D(prdata_2[27]), .Z(
        n231) );
  ND4 U356 ( .A(n234), .B(n233), .C(n232), .D(n231), .Z(n235) );
  AO2 U357 ( .A(prdata_9[27]), .B(n267), .C(n266), .D(n235), .Z(n236) );
  ND2 U358 ( .A(n237), .B(n236), .Z(PRDATA[27]) );
  AO2 U359 ( .A(n260), .B(prdata_1[28]), .C(n259), .D(prdata_6[28]), .Z(n244)
         );
  AO2 U360 ( .A(psel[0]), .B(prdata_0[28]), .C(psel[10]), .D(prdata_10[28]), 
        .Z(n241) );
  AO2 U361 ( .A(psel[4]), .B(prdata_4[28]), .C(psel[7]), .D(prdata_7[28]), .Z(
        n240) );
  AO2 U362 ( .A(psel[3]), .B(prdata_3[28]), .C(psel[5]), .D(prdata_5[28]), .Z(
        n239) );
  AO2 U363 ( .A(psel[8]), .B(prdata_8[28]), .C(psel[2]), .D(prdata_2[28]), .Z(
        n238) );
  ND4 U364 ( .A(n241), .B(n240), .C(n239), .D(n238), .Z(n242) );
  AO2 U365 ( .A(prdata_9[28]), .B(n267), .C(n266), .D(n242), .Z(n243) );
  ND2 U366 ( .A(n244), .B(n243), .Z(PRDATA[28]) );
  AO2 U367 ( .A(n260), .B(prdata_1[29]), .C(n259), .D(prdata_6[29]), .Z(n251)
         );
  AO2 U368 ( .A(psel[0]), .B(prdata_0[29]), .C(psel[10]), .D(prdata_10[29]), 
        .Z(n248) );
  AO2 U369 ( .A(psel[4]), .B(prdata_4[29]), .C(psel[7]), .D(prdata_7[29]), .Z(
        n247) );
  AO2 U370 ( .A(psel[3]), .B(prdata_3[29]), .C(psel[5]), .D(prdata_5[29]), .Z(
        n246) );
  AO2 U371 ( .A(psel[8]), .B(prdata_8[29]), .C(psel[2]), .D(prdata_2[29]), .Z(
        n245) );
  ND4 U372 ( .A(n248), .B(n247), .C(n246), .D(n245), .Z(n249) );
  AO2 U373 ( .A(prdata_9[29]), .B(n267), .C(n266), .D(n249), .Z(n250) );
  ND2 U374 ( .A(n251), .B(n250), .Z(PRDATA[29]) );
  AO2 U375 ( .A(n260), .B(prdata_1[30]), .C(n259), .D(prdata_6[30]), .Z(n258)
         );
  AO2 U376 ( .A(psel[0]), .B(prdata_0[30]), .C(psel[10]), .D(prdata_10[30]), 
        .Z(n255) );
  AO2 U377 ( .A(psel[4]), .B(prdata_4[30]), .C(psel[7]), .D(prdata_7[30]), .Z(
        n254) );
  AO2 U378 ( .A(psel[3]), .B(prdata_3[30]), .C(psel[5]), .D(prdata_5[30]), .Z(
        n253) );
  AO2 U379 ( .A(psel[8]), .B(prdata_8[30]), .C(psel[2]), .D(prdata_2[30]), .Z(
        n252) );
  ND4 U380 ( .A(n255), .B(n254), .C(n253), .D(n252), .Z(n256) );
  AO2 U381 ( .A(prdata_9[30]), .B(n267), .C(n266), .D(n256), .Z(n257) );
  ND2 U382 ( .A(n258), .B(n257), .Z(PRDATA[30]) );
  AO2 U383 ( .A(n260), .B(prdata_1[31]), .C(n259), .D(prdata_6[31]), .Z(n269)
         );
  AO2 U384 ( .A(psel[0]), .B(prdata_0[31]), .C(psel[10]), .D(prdata_10[31]), 
        .Z(n264) );
  AO2 U385 ( .A(psel[4]), .B(prdata_4[31]), .C(psel[7]), .D(prdata_7[31]), .Z(
        n263) );
  AO2 U386 ( .A(psel[3]), .B(prdata_3[31]), .C(psel[5]), .D(prdata_5[31]), .Z(
        n262) );
  AO2 U387 ( .A(psel[8]), .B(prdata_8[31]), .C(psel[2]), .D(prdata_2[31]), .Z(
        n261) );
  ND4 U388 ( .A(n264), .B(n263), .C(n262), .D(n261), .Z(n265) );
  AO2 U389 ( .A(prdata_9[31]), .B(n267), .C(n266), .D(n265), .Z(n268) );
  ND2 U390 ( .A(n269), .B(n268), .Z(PRDATA[31]) );
endmodule


module axi_2_apb_top ( Aclk_i, Aresetn_i, Awid_i, Awaddr_i, Awlen_i, Awsize_i, 
        Awburst_i, Awprot_i, Awvalid_i, Awready_o, Wdata_i, Wstrb_i, Wlast_i, 
        Wvalid_i, Wready_o, Bid_o, Bresp_o, Bvalid_o, Bready_i, Arid_i, 
        Araddr_i, Arlen_i, Arsize_i, Arburst_i, Arprot_i, Arvalid_i, Arready_o, 
        Rid_o, Rdata_o, rresp_o, Rready_i, Rlast_o, Rvalid_o, Pclk_i, 
        Presetn_i, Pselx_o, pwrite_o, penable_o, pprot_o, paddr_o, pwdata_o, 
        pstrb_o, pslverr_i, pready_i, prdata_i_0, prdata_i_1, prdata_i_2, 
        prdata_i_3, prdata_i_4, prdata_i_5, prdata_i_6, prdata_i_7, prdata_i_8, 
        prdata_i_9 );
  input [3:0] Awid_i;
  input [31:0] Awaddr_i;
  input [3:0] Awlen_i;
  input [2:0] Awsize_i;
  input [1:0] Awburst_i;
  input [2:0] Awprot_i;
  input [31:0] Wdata_i;
  input [3:0] Wstrb_i;
  output [3:0] Bid_o;
  output [1:0] Bresp_o;
  input [3:0] Arid_i;
  input [31:0] Araddr_i;
  input [3:0] Arlen_i;
  input [2:0] Arsize_i;
  input [1:0] Arburst_i;
  input [2:0] Arprot_i;
  output [3:0] Rid_o;
  output [31:0] Rdata_o;
  output [1:0] rresp_o;
  output [9:0] Pselx_o;
  output [2:0] pprot_o;
  output [31:0] paddr_o;
  output [31:0] pwdata_o;
  output [3:0] pstrb_o;
  input [9:0] pslverr_i;
  input [9:0] pready_i;
  input [31:0] prdata_i_0;
  input [31:0] prdata_i_1;
  input [31:0] prdata_i_2;
  input [31:0] prdata_i_3;
  input [31:0] prdata_i_4;
  input [31:0] prdata_i_5;
  input [31:0] prdata_i_6;
  input [31:0] prdata_i_7;
  input [31:0] prdata_i_8;
  input [31:0] prdata_i_9;
  input Aclk_i, Aresetn_i, Awvalid_i, Wlast_i, Wvalid_i, Bready_i, Arvalid_i,
         Rready_i, Pclk_i, Presetn_i;
  output Awready_o, Wready_o, Bvalid_o, Arready_o, Rlast_o, Rvalid_o, pwrite_o,
         penable_o;
  wire   wr_2_axi1, use_mwerr_resp1, psel_csr, pready_csr, pslverr_csr, PSELx1,
         PENABLE1, PWRITE1, PREADY1, PSLVERR1, decode_err1;
  wire   [1:0] wr_resp_2_axi1;
  wire   [3:0] wr_resp_id_2_axi1;
  wire   [31:0] prdata_csr;
  wire   [2:0] access_ratio1;
  wire   [31:0] PADDR1;
  wire   [2:0] PPROT1;
  wire   [3:0] PSTRB1;
  tri   Aclk_i;
  tri   Aresetn_i;
  tri   [3:0] Awid_i;
  tri   [31:0] Awaddr_i;
  tri   [3:0] Awlen_i;
  tri   [2:0] Awsize_i;
  tri   [1:0] Awburst_i;
  tri   [2:0] Awprot_i;
  tri   [31:0] Wdata_i;
  tri   [3:0] Wstrb_i;
  tri   Wlast_i;
  tri   [3:0] Arid_i;
  tri   [31:0] Araddr_i;
  tri   [3:0] Arlen_i;
  tri   [2:0] Arsize_i;
  tri   [1:0] Arburst_i;
  tri   [2:0] Arprot_i;
  tri   [3:0] Rid_o;
  tri   [31:0] Rdata_o;
  tri   [1:0] rresp_o;
  tri   Pclk_i;
  tri   Presetn_i;
  tri   [47:0] wa_wdata1;
  tri   wa_push1;
  tri   wa_full1;
  tri   [36:0] wd_wdata1;
  tri   wd_push1;
  tri   wd_full1;
  tri   [47:0] ra_wdata1;
  tri   ra_push1;
  tri   ra_full1;
  tri   [38:0] rd_rdata1;
  tri   rd_empty1;
  tri   rd_pop1;
  tri   waddr_fifo_pop1;
  tri   [47:0] waddr_ctrl_rdata1;
  tri   waddr_fifo_empty1;
  tri   data_ren1;
  tri   [36:0] wdata_strb1;
  tri   data_fe1;
  tri   raddr_fifo_pop1;
  tri   [47:0] raddr_ctrl_rdata1;
  tri   raddr_fifo_empty1;
  tri   rdata_wen1;
  tri   [38:0] rdata_serr1;
  tri   rdata_ff1;
  tri   waddr_ren1;
  tri   raddr_ren1;
  tri   [42:0] awaddr_ctrl1;
  tri   [42:0] araddr_ctrl1;
  tri   waddr_fe1;
  tri   raddr_fe1;
  tri   [31:0] PWDATA1;
  tri   [31:0] PRDATA1;

  AXI_slave AXI_SLAVE_DUT ( .Aclk(Aclk_i), .Aresetn(Aresetn_i), .Awid(Awid_i), 
        .Awaddr(Awaddr_i), .Awlen(Awlen_i), .Awsize(Awsize_i), .Awburst(
        Awburst_i), .Awprot(Awprot_i), .Awvalid(Awvalid_i), .Awready(Awready_o), .Wdata(Wdata_i), .Wstrb(Wstrb_i), .Wlast(Wlast_i), .Wvalid(Wvalid_i), 
        .Wready(Wready_o), .Bid(Bid_o), .Bresp(Bresp_o), .Bvalid(Bvalid_o), 
        .Bready(Bready_i), .Arid(Arid_i), .Araddr(Araddr_i), .Arlen(Arlen_i), 
        .Arsize(Arsize_i), .Arburst(Arburst_i), .Arprot(Arprot_i), .Arvalid(
        Arvalid_i), .Arready(Arready_o), .Rid(Rid_o), .Rdata(Rdata_o), .rresp(
        rresp_o), .Rready(Rready_i), .Rlast(Rlast_o), .Rvalid(Rvalid_o), 
        .w_addr_ctrl(wa_wdata1), .w_addr_wen(wa_push1), .w_addr_full(wa_full1), 
        .w_data_ctrl(wd_wdata1), .w_data_wen(wd_push1), .w_data_full(wd_full1), 
        .r_addr_ctrl(ra_wdata1), .r_addr_wen(ra_push1), .r_addr_full(ra_full1), 
        .r_data_ctrl(rd_rdata1), .r_data_empty(rd_empty1), .r_data_ren(rd_pop1), .wr_resp_2_axi(wr_resp_2_axi1), .wr_bid_2_axi(wr_resp_id_2_axi1), 
        .mstr_wr_2_axi(wr_2_axi1), .use_mwerr_resp(use_mwerr_resp1) );
  fifo_sb FIFO_SB_DUT ( .sclk(Aclk_i), .s_rstn(Aresetn_i), .wa_push(wa_push1), 
        .wa_wdata(wa_wdata1), .wa_full(wa_full1), .wd_push(wd_push1), 
        .wd_wdata(wd_wdata1), .wd_full(wd_full1), .ra_push(ra_push1), 
        .ra_wdata(ra_wdata1), .ra_full(ra_full1), .rd_pop(rd_pop1), .rd_rdata(
        rd_rdata1), .rd_empty(rd_empty1), .mclk(Pclk_i), .m_rstn(Presetn_i), 
        .wa_pop(waddr_fifo_pop1), .wa_rdata(waddr_ctrl_rdata1), .wa_empty(
        waddr_fifo_empty1), .wd_pop(data_ren1), .wd_rdata(wdata_strb1), 
        .wd_empty(data_fe1), .ra_pop(raddr_fifo_pop1), .ra_rdata(
        raddr_ctrl_rdata1), .ra_empty(raddr_fifo_empty1), .rd_push(rdata_wen1), 
        .rd_wdata(rdata_serr1), .rd_full(rdata_ff1) );
  addr_cal ADDR_CAL_DUT ( .pclk(Pclk_i), .presetn(Presetn_i), .waddr_ren(
        waddr_ren1), .raddr_ren(raddr_ren1), .waddr_ctrl_rdata(
        waddr_ctrl_rdata1), .raddr_ctrl_rdata(raddr_ctrl_rdata1), 
        .waddr_fifo_empty(waddr_fifo_empty1), .raddr_fifo_empty(
        raddr_fifo_empty1), .waddr_fifo_pop(waddr_fifo_pop1), .raddr_fifo_pop(
        raddr_fifo_pop1), .r_write_prot_addr_id(awaddr_ctrl1), 
        .r_read_prot_addr_id(araddr_ctrl1), .w_addr_fe(waddr_fe1), .r_addr_fe(
        raddr_fe1) );
  apb_csr APB_CSR_DUT ( .presetn(Presetn_i), .pclk(Pclk_i), .psel(psel_csr), 
        .penable(penable_o), .pwrite(pwrite_o), .paddr(paddr_o), .pwdata(
        pwdata_o), .prdata(prdata_csr), .pready(pready_csr), .pslverr(
        pslverr_csr), .use_mwerr_resp(use_mwerr_resp1), .wr_rd_ratio(
        access_ratio1) );
  apb_master_if APB_MASTER_DUT ( .awaddr_ctrl(awaddr_ctrl1), .waddr_ren(
        waddr_ren1), .waddr_fe(waddr_fe1), .wdata_strb(wdata_strb1), 
        .data_ren(data_ren1), .data_fe(data_fe1), .araddr_ctrl(araddr_ctrl1), 
        .raddr_ren(raddr_ren1), .raddr_fe(raddr_fe1), .rdata_serr(rdata_serr1), 
        .rdata_wen(rdata_wen1), .rdata_ff(rdata_ff1), .wr_resp_2_axi(
        wr_resp_2_axi1), .wr_resp_id_2_axi(wr_resp_id_2_axi1), .wr_2_axi(
        wr_2_axi1), .access_ratio(access_ratio1), .PCLK(Pclk_i), .PRESETn(
        Presetn_i), .PSEL(PSELx1), .PENABLE(PENABLE1), .PADDR(PADDR1), .PPROT(
        PPROT1), .PWRITE(PWRITE1), .PWDATA(PWDATA1), .PSTRB(PSTRB1), .PREADY(
        PREADY1), .PRDATA(PRDATA1), .PSLVERR(PSLVERR1), .decode_err_BAR(
        decode_err1) );
  apb_slave_selector APB_SLAVE_SELECTOR_DUT ( .PSELx(PSELx1), .PWRITE(PWRITE1), 
        .PENABLE(PENABLE1), .PPROT(PPROT1), .PADDR(PADDR1), .PWDATA(PWDATA1), 
        .PSTRB(PSTRB1), .PSLVERR(PSLVERR1), .PREADY(PREADY1), .PRDATA(PRDATA1), 
        .psel({psel_csr, Pselx_o}), .pwrite(pwrite_o), .penable(penable_o), 
        .pprot(pprot_o), .paddr(paddr_o), .pwdata(pwdata_o), .pstrb(pstrb_o), 
        .pslverr({pslverr_csr, pslverr_i}), .pready({pready_csr, pready_i}), 
        .prdata_0(prdata_i_0), .prdata_1(prdata_i_1), .prdata_2(prdata_i_2), 
        .prdata_3(prdata_i_3), .prdata_4(prdata_i_4), .prdata_5(prdata_i_5), 
        .prdata_6(prdata_i_6), .prdata_7(prdata_i_7), .prdata_8(prdata_i_8), 
        .prdata_9(prdata_i_9), .prdata_10(prdata_csr), .decode_err_BAR(
        decode_err1) );
endmodule

