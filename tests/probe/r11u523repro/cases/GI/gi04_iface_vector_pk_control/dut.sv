interface fi;
  logic [1:0][3:0] w;
endinterface
module top(input logic [7:0] s, output logic [3:0] o);
  fi u();
  assign u.w = s;
  assign o = u.w[1];
endmodule
