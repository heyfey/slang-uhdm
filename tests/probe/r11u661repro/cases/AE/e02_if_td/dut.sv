module top(input logic c, output logic o);
  if (1) begin : g
    typedef enum logic {A, B} e_t;
    e_t s;
    assign s = c ? A : B;
    assign o = s;
  end
endmodule
