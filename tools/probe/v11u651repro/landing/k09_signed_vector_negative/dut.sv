module top(output logic [31:0] o);
  function automatic int f(int a);
    return a + 3;
  endfunction
  localparam logic signed [7:0] P = f(-9);
  localparam int signed Q = f(-9);
  logic [31:0] x;
  assign x = Q;
  assign o = P;
endmodule
