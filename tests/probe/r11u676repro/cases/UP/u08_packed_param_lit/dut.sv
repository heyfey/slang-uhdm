module core (output logic [7:0] o);
  localparam logic [8-1:0] RC = 8'h82;
  assign o = RC;
endmodule
module top(output logic [7:0] o);
  core u(.o);
endmodule
