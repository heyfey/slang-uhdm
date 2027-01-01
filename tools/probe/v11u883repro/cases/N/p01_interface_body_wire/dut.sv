interface intf;
  typedef struct packed { logic [3:0] a; logic b; } u_t;
  typedef u_t v_t;
  wire u_t w1;
  wire v_t w2;
endinterface
module t(output logic [4:0] o);
  intf i();
  assign o = i.w1;
endmodule
