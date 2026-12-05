// c09 inside an instantiated module.
module sub(input logic [15:0] x, output logic [3:0] y [2]);
  for (genvar s = 0; s < 2; s++) begin : g
    assign y[s] = 4'(x[s*4 +: 4]);
  end
endmodule
module dut(input logic [15:0] x, output logic [3:0] y [2]);
  sub u (.x(x), .y(y));
endmodule
