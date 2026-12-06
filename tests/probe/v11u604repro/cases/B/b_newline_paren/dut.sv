module top (output logic [31:0] o);
  localparam p = $bits(
    struct packed { logic [3:0] a;
                    logic b; });
  assign o = p;
endmodule
