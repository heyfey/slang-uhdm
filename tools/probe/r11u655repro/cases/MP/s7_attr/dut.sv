`define ATTR(arg) (* attr = `"`\`"arg`\`"`" *)
module top;
  `ATTR(test) reg r;
endmodule
