// pass 784 verifier grid QV: a module with n01's net declaration instantiated three times in a generate-for, the size an unsized based literal `['h5]`
module sub (input logic [3:0] d ['h5], output logic [7:0] o);
  wire [7:0] w = $low(d);
  assign o = w;
endmodule
module dut (input logic [3:0] d ['h5], output logic [7:0] o [3]);
  for (genvar i = 0; i < 3; i++) begin : g
    sub u (.d(d), .o(o[i]));
  end
endmodule
