module instruction_memory(
  input  wire [7:0]  address,
  output reg  [14:0] out
);
  always @* begin
    // Opcodes/literales dummy. Para fluir la síntesis, basta con algo estable.
    // Puedes mapear casos reales más tarde si quieres.
    case (address)
      8'd0: out = 15'h0000;  // NOP
      8'd1: out = 15'h0000;
      default: out = 15'h0000;
    endcase
  end
endmodule
