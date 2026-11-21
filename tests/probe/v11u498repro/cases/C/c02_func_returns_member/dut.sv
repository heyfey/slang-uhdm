package cq;
  typedef struct packed { logic [7:0] m1; logic [7:0] m2; } q_t;
  localparam q_t QC = '{m1: 8'd5, m2: 8'd6};
  function automatic logic [7:0] pick(); logic [7:0] t; t = QC.m2; return t; endfunction
endpackage
module top(output logic [7:0] y, output logic [7:0] z);
  assign y = cq::pick();
  assign z = cq::QC.m1;
endmodule
