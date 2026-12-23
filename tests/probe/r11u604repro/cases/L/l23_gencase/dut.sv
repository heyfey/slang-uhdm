interface bus_if #(parameter int P = 4);
  localparam int L = P*2;
  logic [15:0] d;
endinterface
module child (bus_if sub, output logic [7:0] o);
  case (sub.P)
    4: begin : g
      assign o = sub.d[7:0];
    end
    default: begin : h
      assign o = 0;
    end
  endcase
endmodule
module top (output logic [7:0] o);
  bus_if b ();
  child c (.sub(b), .o(o));
endmodule
