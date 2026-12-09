module child(output logic [3:0] o);
  let A = 1;
  assign o = A;
endmodule
module top(output logic [3:0] o);
  child u(.o(o));
endmodule
