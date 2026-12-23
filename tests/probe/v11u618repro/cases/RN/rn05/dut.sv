module child #(parameter int N = 4) (output logic [N-1:0] o);
  parameter logic [N-1:0] P = 10/0;
  assign o = P;
endmodule
module top(output logic [7:0] o);
  child u(.o(o));
  defparam u.N = 8;
endmodule
