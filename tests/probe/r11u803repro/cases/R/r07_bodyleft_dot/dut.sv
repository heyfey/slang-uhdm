// § pasteRunRunningLayout803
`define TB rq``.value[1]
module top(output logic y);
  struct packed { logic [3:0] value; } rq;
  assign rq = 4'h5;
  assign y = `TB & 1'b1;
endmodule
