// landing 890 z04: implicit nets named in port actuals, bare, declared nets inside operations, and calls with typed returns
module sub (input [3:0] data, input en, output [3:0] q);
  assign q = en ? data : 4'h0;
endmodule
module dut (input [3:0] x, output [3:0] q0, output [3:0] q1, output [3:0] q2, output [3:0] q3);
  function automatic [3:0] narrow(input [7:0] v);
    return v[3:0];
  endfunction
  function automatic int wide(input [3:0] v);
    return v + 1;
  endfunction
  sub s0 (.data(x), .en(imp_bare), .q(q0));
  wire w_not, w_a, w_b;
  sub s1 (.data(x), .en(~w_not), .q(q1));
  sub s2 (.data(x), .en(w_a & w_b), .q(q2));
  sub s3 (.data(narrow({x, x})), .en(wide(x) > 2), .q(q3));
endmodule
