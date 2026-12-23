module m #(parameter int D = 4, parameter type T = logic [15:0], parameter type U = logic)
    (input logic c, output logic [5:0] o);
  T [D-1:0] body_v;
  for (genvar i = 0; i < 2; i++) begin : g
    T [D-1:0] v;
    T [1:0][D-1:0] v2;
    U [D-1:0] u;
    T s;
    T [D-1:0] arr [2];
    always_ff @(posedge c) begin
      v <= '0;
      v2 <= '1;
      u <= '0;
      s <= '0;
      arr[0] <= '0;
      arr[1] <= '1;
    end
    assign o[i] = ^v ^ ^v2 ^ ^u ^ ^s ^ ^arr[0] ^ ^arr[1];
  end
  if (D > 1) begin : h
    T [D-1:0] v;
    if (D > 2) begin : hh
      T [0:D-1] w;
      always_ff @(posedge c) w <= '0;
      assign o[3] = ^w;
    end else begin : hh
      assign o[3] = 1'b0;
    end
    always_ff @(posedge c) v <= '0;
    assign o[2] = ^v;
  end
  always_ff @(posedge c) body_v <= '0;
  assign o[4] = ^body_v;
  assign o[5] = 1'b0;
endmodule
module top (input logic c, output logic [5:0] o0, o1, o2);
  typedef struct packed { logic a; logic [2:0] b; } st_t;
  m u0 (c, o0);
  m #(.D(3), .T(logic [7:0])) u1 (c, o1);
  m #(.T(st_t), .U(bit)) u2 (c, o2);
endmodule
