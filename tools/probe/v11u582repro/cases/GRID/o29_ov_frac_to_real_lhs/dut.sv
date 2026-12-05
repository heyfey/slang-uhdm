module ch #(parameter real R = 1.5) (output real q);
  assign q = R;
endmodule
module top (output real q);
  ch #(.R(4.25)) u(.q(q));
endmodule
