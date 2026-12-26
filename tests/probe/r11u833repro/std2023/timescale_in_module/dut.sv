// § std2023Default833: a `timescale inside a module (1800-2023 rejects it): Surelog v2.3 warns (PP0129) and reads it, the reading stays 1800-2017
module top(output logic o);
`timescale 1ns/10ps
  assign o = 1'b1;
endmodule
