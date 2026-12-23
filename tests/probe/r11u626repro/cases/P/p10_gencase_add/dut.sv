module dut #(parameter int S = 1) (output logic [31:0] o);
  case (S)
    1: begin : g
      logic [31:0] lv;
      assign lv = 1'b1 ? (32'd2 + 32'd3) : 32'd0;
    end
  endcase
  assign o = g.lv;
endmodule
