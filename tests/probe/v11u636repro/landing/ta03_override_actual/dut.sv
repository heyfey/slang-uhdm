package pk;
  parameter int A = 3;
  parameter int B = 5;
  localparam int L = 7;
  function automatic int f(input int x); return x + 1; endfunction
endpackage
module child #(parameter int W = 2) (output logic [7:0] o);
  assign o = W;
endmodule
module top(output logic [7:0] o);
  child #(.W(pk::A ? 4 : 2)) u(.o(o));
endmodule
