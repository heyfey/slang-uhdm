// § pasteRunRunningLayout803 (abstention: the run runs on into a nested call)
`define V value
`define TN(Q) Q``.`V
module top(output logic [3:0] y);
  struct packed { logic [3:0] value; } rq;
  assign rq = 4'h5;
  assign y = `TN(rq) & 4'h1;
endmodule
