module dut (input logic [7:0] a, output logic [7:0] y);
  typedef struct packed {
    logic [7:0] x;
  } struct_t;
  typedef struct_t a_t;
  if (1) begin : g
    a_t c;
    assign c = a;
    assign y = c;
  end
endmodule
