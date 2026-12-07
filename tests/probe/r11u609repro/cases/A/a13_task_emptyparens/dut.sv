module dut(output logic [2:0] o);
  logic [2:0] q;
  task automatic t();
    logic [2:0] e;
    e[0] = 1'b1;
    q = e;
  endtask
  initial t();
  assign o = q;
endmodule
