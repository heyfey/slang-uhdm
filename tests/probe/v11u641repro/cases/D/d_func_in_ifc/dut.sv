interface chan #(parameter type DT = logic) ();
  DT data;
  function automatic logic get();
    return ^data;
  endfunction
endinterface
module sink (chan ch, output logic o);
  assign o = ch.get();
endmodule
module dut (output logic o);
  typedef struct packed { logic f; logic [2:0] g; } pay_t;
  chan #(.DT(pay_t)) c0 ();
  sink s (.ch(c0), .o(o));
endmodule
