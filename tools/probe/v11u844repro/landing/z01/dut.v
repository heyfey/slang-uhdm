module y01(input [3:0] type, input ref, output [3:0] new, output do);
  wire [3:0] bit = type + 4'd1;
  reg logic;
  wire var, context;
  parameter expect = 2;
  localparam soft = expect + 1;
  assign new = bit & {4{ref}};
  assign var = type[0];
  assign context = var ^ ref;
  always @(posedge ref) logic <= context;
  assign do = logic;
  genvar global;
  generate
    for (global = 0; global < soft; global = global + 1) begin : final
      wire byte = type[global];
    end
  endgenerate
endmodule
