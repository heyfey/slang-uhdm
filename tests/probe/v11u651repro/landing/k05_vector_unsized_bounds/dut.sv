module top(output logic [31:0] o);
  function automatic int f(int a);
    return a + 3;
  endfunction
  localparam logic ['d7:'d0] P = f(1);
  localparam bit [7:0] Q = f(2);
  logic [31:0] x;
  assign x = Q;
  assign o = P;
endmodule
