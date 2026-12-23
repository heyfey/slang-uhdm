package p1;
  task automatic run(output logic v);
    v = 1'b0;
  endtask
endpackage
package p2;
  function automatic logic run(logic v);
    return v;
  endfunction
endpackage
module m1 (input logic i, output logic o);
  import p1::run;
  function automatic logic own(logic v);
    return v;
  endfunction
  logic q;
  always_comb run(q);
  assign o = q ^ own(i);
endmodule
module m2 (input logic i, output logic o);
  import p2::run;
  function automatic logic own(logic v);
    return v;
  endfunction
  assign o = run(i) ^ own(i);
endmodule
module top (input logic i, output logic o, output logic o2);
  m1 u1(.i(i), .o(o));
  if (0) begin : g
    m2 u2(.i(i), .o(o2));
  end else begin : h
    assign o2 = 1'b0;
  end
endmodule
