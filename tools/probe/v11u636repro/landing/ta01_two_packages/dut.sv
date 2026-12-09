package pk;
  parameter int A = 3;
  parameter int B = 5;
  localparam int L = 7;
  function automatic int f(input int x); return x + 1; endfunction
endpackage
package pb;
  parameter int B = 9;
endpackage
module top(output logic [7:0] o);
  localparam int P = pk::A ? pb::B : 0;
  assign o = P;
endmodule
