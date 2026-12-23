program p(input logic i, output logic o);
logic t;
initial t = 0;
assign o = i;
initial t = 1;
final $display("done");
endprogram
module top;
logic a, b;
p u(a, b);
endmodule
