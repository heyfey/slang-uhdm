package p;
  function automatic logic [7:0] g(logic [7:0] x, logic [4:0] r);
    logic [7:0] o;
    o = x;
    o[4:0] ^= r;
    return o;
  endfunction
endpackage
module top #(parameter bit D = 0, parameter int W = 8) (input logic [7:0] a, output logic [7:0] y);
  logic [2:0][7:0] d;
  assign d[0] = a;
  for (genvar k = 0; k < 2; k++) begin : gr
    logic [7:0] u, v;
    assign u = d[k];
    if (D) begin : gdec
      assign v = u;
    end else begin : genc
      if (W == 8) begin : gd
        assign v = p::g(u, 5'd1);
      end else begin : gx
        assign v = u;
      end
    end
    assign d[k+1] = v;
  end
  assign y = d[2];
endmodule
