package cfgpkg;
  typedef struct packed { logic [7:0] alpha; logic [3:0] beta; } conf_s;
  localparam conf_s DEFAULTS = '{alpha: 8'd7, beta: 4'd2};
endpackage
module dut import cfgpkg::*; #(parameter conf_s CONF = DEFAULTS) (input logic din, output logic [3:0] dout);
  for (genvar idx = 0; idx < 4; idx++) begin : lane
    if (CONF.beta != 2) begin : on
      assign dout[idx] = din;
    end else begin : off
      assign dout[idx] = 1'b1;
    end
  end
endmodule
