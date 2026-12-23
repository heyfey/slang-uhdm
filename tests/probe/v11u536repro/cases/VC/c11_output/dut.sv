module leaf #(parameter W = 4)(output logic [W-1:0] y);
  assign y = '1;
endmodule
module mid #(parameter SZ = 32)(output logic [31:0] o);
  leaf #(.W($clog2(SZ))) u(.y(o[$clog2(SZ)-1:0]));
endmodule
module top; logic [31:0] o; mid m(.o(o)); endmodule
