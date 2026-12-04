module child(input logic [3:0] a, output logic [3:0] o);
  assign o = a;
endmodule
module dut(input logic [15:0] a, output logic [15:0] o_flat);
  function automatic int f(int x); return x; endfunction
  for (genvar i = 0; i < 4; i++) begin : gi
    child c(.a(a[f(i)*4 +: 4]), .o(o_flat[f(i)*4 +: 4]));
  end
endmodule
