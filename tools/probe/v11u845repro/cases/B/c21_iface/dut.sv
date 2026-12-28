interface ifc #(parameter p = 16'h1234) (output logic [31:0] n);
  assign n = $bits(p);
endinterface

module top(output logic [31:0] n);
  ifc i0(.n(n));
endmodule
