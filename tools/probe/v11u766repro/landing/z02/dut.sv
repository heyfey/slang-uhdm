package pk;
  typedef enum logic [1:0] { IDLE, RUN, DONE } st_e;
  typedef struct packed {
    st_e        st;
    logic       lock;
    logic [1:0] mode;
  } cfg_t;
  parameter cfg_t RST = '{st: IDLE, lock: 1'b0, mode: 2'b01};
  parameter cfg_t TAB [3] = '{
    '{st: IDLE, lock: 1'b0, mode: 2'b00},
    '{st: RUN,  lock: 1'b1, mode: 2'b01},
    '{st: DONE, lock: 1'b0, mode: 2'b10}
  };
endpackage
module m_b (input logic [4:0] i, output logic o);
  function automatic logic f(pk::cfg_t x);
    return x.lock;
  endfunction
  assign o = f(i);
endmodule
module m_d import pk::*; #(parameter cfg_t Rst = RST) (input logic [4:0] i, output logic o);
  function automatic logic g(cfg_t   y);
    return y.mode[0];
  endfunction
  assign o = g(i) ^ Rst.lock;
endmodule
module m_f (input logic [4:0] i, output logic o);
  function automatic logic h(pk::cfg_t      z);
    return z.mode[1];
  endfunction
  assign o = h(i);
endmodule
module m_a import pk::*; (input logic i, output logic o);
  assign o = i;
endmodule
module m_c import pk::*; #(parameter cfg_t Tab [3] = TAB) (input logic i, output logic o);
  assign o = i ^ Tab[1].lock;
endmodule
module m_e import pk::*; (input logic i, output logic o);
  cfg_t c;
  assign c = {i, i, i, i, i};
  assign o = c.lock;
endmodule
module m_g import pk::*; (input logic i, output logic o);
  assign o = i;
endmodule
module top import pk::*; (input logic [4:0] i, output logic [6:0] o);
  m_a ua (.i(i[0]), .o(o[0]));
  m_b ub (.i(i), .o(o[1]));
  m_c uc (.i(i[1]), .o(o[2]));
  m_d #(.Rst('{st: RUN, lock: 1'b1, mode: 2'b11})) ud (.i(i), .o(o[3]));
  m_e ue (.i(i[2]), .o(o[4]));
  m_f uf (.i(i), .o(o[5]));
  m_g ug (.i(i[3]), .o(o[6]));
endmodule
