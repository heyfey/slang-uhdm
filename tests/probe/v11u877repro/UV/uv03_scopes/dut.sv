// verifier 877 attack grid UI: reads through an unknown module's instance, by scope
module top(input logic a, output logic o1, output logic o2, output logic o3, output logic o4, output logic o5);
  sub u(.a(a));
  sub #(.P(1)) w1(), w2();
  if (1) begin : gb
    assign o1 = u.s;
  end
  initial begin : nb
    o2 = u.s;
  end
  function automatic logic f();
    return u.s;
  endfunction
  task automatic t(output logic q);
    q = u.s;
  endtask
  initial o3 = f();
  initial t(o4);
  assign o5 = w2.s;
endmodule
