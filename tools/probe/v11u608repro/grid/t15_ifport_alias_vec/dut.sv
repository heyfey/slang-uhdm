interface types;
  typedef logic [7:0] byte_t;
endinterface
interface fi (types t);
  typedef t.byte_t byte_t;
  byte_t f;
  byte_t [1:0] g;
endinterface
module top;
  types t();
  fi u(t);
  fi v(t);
  assign u.f = 8'h12; assign v.g = 16'h1;
endmodule
