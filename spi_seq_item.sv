class spi_seq_item extends uvm_sequence_item;
  rand bit [31:0] data;
  rand bit [7:0]  addr;
  rand bit        wr_rd; // 1=write, 0=read
  rand bit [3:0]  spi_len; // 1-4 bytes

  constraint c_len { spi_len inside {[1:4]}; }
  constraint c_addr { addr inside {[0:255]}; }

  `uvm_object_utils_begin(spi_seq_item)
    `uvm_field_int(data, UVM_ALL_ON)
    `uvm_field_int(addr, UVM_ALL_ON)
    `uvm_field_int(wr_rd, UVM_ALL_ON)
  `uvm_object_utils_end

  function new(string name="spi_seq_item");
    super.new(name);
  endfunction
endclass
