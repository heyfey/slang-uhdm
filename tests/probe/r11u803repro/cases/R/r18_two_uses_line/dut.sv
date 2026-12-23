// § pasteRunRunningLayout803
`define TG(Q, I) Q``.value[I]
module top(output logic y);
  struct packed { logic [3:0] value; } rq;
  assign rq = 4'h5;
  assign y = `TG(rq, 1) & `TG(rq, 2);
endmodule
