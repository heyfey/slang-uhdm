module leaf(output logic [3:0] o);
  let A = 1;
  assign o = A;
endmodule
module mid(output logic [3:0] o);
  leaf u (.o(o));
endmodule
module top(output logic [3:0] o);
  mid u (.o(o));
endmodule
