module dut (input logic a, output logic [7:0] y);
  task automatic drive(input logic bit0, output logic [7:0] o);
    o = 8'h0;
    o[0] = bit0;
    if (o == 8'h1) o = 8'hff;
  endtask
  always_comb drive(a, y);
endmodule
