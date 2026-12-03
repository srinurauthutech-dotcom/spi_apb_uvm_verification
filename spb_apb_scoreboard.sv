class spi_apb_scoreboard extends uvm_scoreboard;
  `uvm_component_utils(spi_apb_scoreboard)

  uvm_tlm_analysis_fifo #(spi_seq_item) spi_fifo;
  uvm_tlm_analysis_fifo #(apb_seq_item) apb_fifo;

  spi_seq_item spi_item;
  apb_seq_item apb_item;

  int pass_cnt, fail_cnt;

  function new(string name, uvm_component parent);
    super.new(name, parent);
  endfunction

  function void build_phase(uvm_phase phase);
    spi_fifo = new("spi_fifo", this);
    apb_fifo = new("apb_fifo", this);
  endfunction

  task run_phase(uvm_phase phase);
    forever begin
      spi_fifo.get(spi_item);
      apb_fifo.get(apb_item);

      // Check: SPI data should match APB data
      if(spi_item.data == apb_item.data && spi_item.addr == apb_item.addr) begin
        `uvm_info("SCB", $sformatf("PASS: addr=%0h data=%0h", apb_item.addr, apb_item.data), UVM_LOW)
        pass_cnt++;
      end else begin
        `uvm_error("SCB", $sformatf("FAIL: SPI data=%0h addr=%0h vs APB data=%0h addr=%0h",
                  spi_item.data, spi_item.addr, apb_item.data, apb_item.addr))
        fail_cnt++;
      end
    end
  endtask

  function void report_phase(uvm_phase phase);
    `uvm_info("SCB", $sformatf("Total PASS=%0d FAIL=%0d", pass_cnt, fail_cnt), UVM_LOW)
  endfunction
endclass
