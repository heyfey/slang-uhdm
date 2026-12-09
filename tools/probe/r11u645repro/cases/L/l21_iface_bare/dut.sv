interface ifc(output logic [3:0] o);
  let A = 1;
  assign o = A;
endinterface
module top(output logic [3:0] o);
  ifc u(.o(o));
endmodule
