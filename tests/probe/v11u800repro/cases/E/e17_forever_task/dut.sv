module dut(input logic c);
  task automatic t();
    forever begin
      @(posedge c);
      fork : ft join_none : ft
    end
  endtask
  initial t();
endmodule
