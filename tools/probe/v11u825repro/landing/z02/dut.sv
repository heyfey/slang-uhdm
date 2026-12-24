package qp;
  typedef logic [11:0] w_t;
  class K;
    int k;
    logic [3:0] n;
    function int run();
      int acc;
      acc = 0;
      for (this.k = 0; this.k < 3; this.k = this.k + 1) acc = acc + this.k;
      for (this.n = 4'd0; this.n < 4'd2; this.n = this.n + 4'd1) acc = acc + 1;
      return acc;
    endfunction
  endclass
endpackage
module sub #(parameter int W = $size(logic [5:0])) (output logic [W-1:0] o);
  localparam a = $size(logic [5:0]);
  localparam int b = $size(bit [3:0]);
  localparam c = $high(logic [7:2]);
  localparam d = $size(reg signed [9:0]);
  localparam e = $size(logic [3:0][7:0]);
  localparam f = $size(int);
  localparam g = $bits(logic [5:0]);
  function automatic int h();
    return $size(logic [4:0]);
  endfunction
  assign o = W'(a + b + c + d + e + f + g + h());
endmodule
module top (output logic [5:0] o, output logic [2:0] p);
  qp::K obj;
  sub u0 (.o(o));
  sub #(.W(3)) u1 (.o(p));
endmodule
