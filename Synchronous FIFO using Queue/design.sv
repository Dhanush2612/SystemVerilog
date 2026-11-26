// Project Name : Synchronous FIFO using Queue
// Description  : Design of 8x8 synchronous FIFO using SystemVerilog queue.

module sync_fifo (
    input        clk,
    input        rst,
    input  [7:0] d_in,
    input        wr_en,
    input        rd_en,

    output reg [7:0] d_out,
    output reg       full,
    output reg       empty,
    output reg       half_full,
    output reg       half_empty,
    output reg       almost_full,
    output reg       almost_empty
);

    // FIFO queue
    reg [7:0] fifo [$];

    // Number of data items currently in FIFO
    reg [3:0] count;


    // Read and write operations
    always @(posedge clk) begin

        if (rst) begin

            fifo.delete();
            count  <= 0;
            d_out  <= 0;

        end

        else begin

            case ({wr_en, rd_en})

                // Write only
                2'b10: begin

                    if (!full) begin
                        fifo.push_back(d_in);
                        count <= count + 1;
                    end

                end


                // Read only
                2'b01: begin

                    if (!empty) begin
                        d_out <= fifo.pop_front();
                        count <= count - 1;
                    end

                end


                // Both read and write
                2'b11: begin

                    // If FIFO is neither full nor empty,
                    // perform both operations.
                    if (!full && !empty) begin

                        fifo.push_back(d_in);
                        d_out <= fifo.pop_front();

                        count <= count;

                    end

                    // If FIFO is full, allow read and write
                    // so count remains full.
                    else if (full) begin

                        d_out <= fifo.pop_front();
                        fifo.push_back(d_in);

                        count <= count;

                    end

                    // If FIFO is empty, only write.
                    else if (empty) begin

                        fifo.push_back(d_in);

                        count <= count + 1;

                    end

                end


                // No operation
                default: begin

                    // No operation required

                end

            endcase

        end

    end


    // FIFO status flags
    always @(*) begin

        // Default values
        full         = 0;
        empty        = 0;
        half_full    = 0;
        half_empty   = 0;
        almost_full  = 0;
        almost_empty = 0;


        // Empty
        if (count == 0)
            empty = 1;


        // Almost Empty
        if (count == 1)
            almost_empty = 1;


        // Half Empty
        if (count <= 4)
            half_empty = 1;


        // Half Full
        if (count >= 4)
            half_full = 1;


        // Almost Full
        if (count == 7)
            almost_full = 1;


        // Full
        if (count == 8)
            full = 1;

    end

endmodule