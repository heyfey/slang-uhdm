interface fi;
  typedef struct packed { logic [3:0] a; logic [3:0] b; } s_t;
  typedef s_t r_t;
  r_t [1:0] f;
endinterface
module top;
  fi u();
  fi v();
  assign u.f = 16'h1234; assign v.f = u.f;
endmodule
