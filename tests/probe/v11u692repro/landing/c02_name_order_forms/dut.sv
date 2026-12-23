class Target; int v; endclass
class holder;
  typedef Target t_t;
endclass
class Ab;
  typedef holder::t_t a_t;
  a_t m;
endclass
class _lead;
  typedef holder::t_t a_t;
  a_t m;
endclass
class a1;
  typedef holder::t_t a_t;
  a_t m;
endclass
class i_mid;
  typedef holder::t_t a_t;
  a_t m;
endclass
class zlast;
  typedef holder::t_t a_t;
  a_t m;
endclass
module top;
  Ab h0;
  _lead h1;
  a1 h2;
  i_mid h3;
  zlast h4;
endmodule
