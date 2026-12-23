package p;
  typedef struct packed { logic [1:0] sel; logic [3:0] addr; } pa_t;
  parameter bit [1:0] Sel = 1;
  parameter pa_t Arr [2] = '{ '{sel: Sel, addr: 4'd1}, '{sel: Sel, addr: 4'd2} };
endpackage
module m_par import p::*; #(parameter pa_t L = Arr[1]) (output logic [5:0] q);
  assign q = L;
endmodule
module dut (output logic [5:0] q);
  m_par u6 (.q(q));
endmodule
