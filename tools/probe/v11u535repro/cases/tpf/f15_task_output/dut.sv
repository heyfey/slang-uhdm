module sub #(parameter type T = logic [3:0]) (input logic [7:0] d, output logic [7:0] y);
  task automatic t(input logic [7:0] i, output T [1:0] o); o = i; endtask
  always_comb t(d, y);
endmodule
module dut(input logic [7:0] d, output logic [7:0] y0);
  sub u0(.d(d), .y(y0));
endmodule
