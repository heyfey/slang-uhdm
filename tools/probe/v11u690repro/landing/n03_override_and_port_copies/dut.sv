interface bus #(parameter bit LOCAL = 1) ();
  logic v;
  assign v = LOCAL;
endinterface
module c #(parameter bit P = 1) (output logic o);
  assign o = P;
endmodule
module ci #(parameter int P = 7) (output logic o);
  assign o = P[0];
endmodule
module cw #(parameter bit [3:0] P = 4'd3) (output logic o);
  assign o = P[0];
endmodule
module user (bus b, output logic o);
  assign o = b.v;
endmodule
module mid #(parameter bit Q = 0) (output logic o);
  c #(.P(Q)) u(.o(o));
endmodule
module top (output logic [2:0] o [9]);
  function automatic bit is_local(int n);
    return n == 2;
  endfunction
  for (genvar i = 0; i < 3; ++i) begin : g
    localparam bit L = is_local(i);
    localparam bit E = i == 1;
    c #(.P(L)) u0(.o(o[0][i]));
    c #(L) u1(.o(o[1][i]));
    c #(.P(!L)) u2(.o(o[2][i]));
    c #(.P(E)) u3(.o(o[3][i]));
    ci #(.P(L)) u4(.o(o[4][i]));
    cw #(.P(L)) u5(.o(o[5][i]));
    mid #(.Q(L)) u6(.o(o[6][i]));
    bus #(.LOCAL(L)) b0();
    user x0(.b(b0), .o(o[7][i]));
    bus b1();
    user x1(.b(b1), .o(o[8][i]));
  end
endmodule
