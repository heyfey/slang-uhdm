module dut (input logic a, output logic [2:0] y);
  task t;
    input logic bit0;
    output logic [2:0] o;
    logic [2:0] e;
    begin
      e = 3'b0;
      e[0] = bit0;
      o = e;
    end
  endtask
  always_comb t(a, y);
endmodule
