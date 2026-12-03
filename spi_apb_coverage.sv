covergroup apb_cg with function sample(bit [7:0] addr, bit wr_rd, bit [31:0] data);
  ADDR_CP: coverpoint addr {
    bins low = {[0:63]};
    bins mid = {[64:191]};
    bins high = {[192:255]};
  }
  WR_RD_CP: coverpoint wr_rd;
  DATA_CP: coverpoint data {
    bins zero = {0};
    bins all_ones = {32'hFFFF_FFFF};
    bins others = {[1:32'hFFFF_FFFE]};
  }
  ADDR_X_WR: cross ADDR_CP, WR_RD_CP;
endgroup
