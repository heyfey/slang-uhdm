// ports of an anonymous enum type: ANSI inputs and outputs, the constants
// read in a continuous assignment and in a case statement, two anonymous
// enums in one module, the module as a top and as a child whose enum
// ports are left open, and a named enum port as the control
module child(input enum logic [1:0] { IDLE, RUN, DONE } st,
             output enum logic { OFF, ON } led,
             output logic busy);
  assign busy = (st == RUN);
  always_comb begin
    case (st)
      IDLE: led = OFF;
      DONE: led = OFF;
      default: led = ON;
    endcase
  end
endmodule
package pk;
  typedef enum logic [1:0] { A0, A1, A2 } named_t;
endpackage
module named_child(input pk::named_t n, output logic z);
  assign z = (n == pk::A2);
endmodule
module top(input logic [1:0] raw, output logic busy, output logic z);
  child c (.st(), .led(), .busy(busy));
  named_child nc (.n(pk::named_t'(raw)), .z(z));
endmodule
