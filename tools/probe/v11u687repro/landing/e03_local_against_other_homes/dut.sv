module leaf #(parameter int K = 0) (input logic [3:0] i, output logic [3:0] o);
  typedef struct packed {logic a; logic b;} e_t;
  typedef struct packed {logic h; e_t [1:0] m;} w_t;
  e_t [1:0] mv;
  w_t ws;
  function automatic logic [3:0] f(input e_t [1:0] x);
    e_t [1:0] loc;
    loc = x;
    return loc;
  endfunction
  assign mv = i;
  assign ws = {1'b0, i};
  if (K == 0) begin : g
    logic [3:0] t;
    always_comb begin
      e_t [1:0] gl;
      gl = i;
      t = gl;
    end
    assign o = t ^ f(mv) ^ ws.m;
  end else begin : g
    e_t [1:0] gm;
    assign gm = i;
    assign o = gm ^ f(mv);
  end
endmodule
module top(input logic [3:0] i, input logic [3:0] pin, output logic [3:0] o0, o1, o2, o3);
  leaf u0(i, o0);
  leaf #(.K(1)) u1(i, o1);
  leaf u2(~i, o2);
  always_comb begin
    logic [1:0][1:0] plain;
    plain = pin;
    o3 = plain;
  end
endmodule
