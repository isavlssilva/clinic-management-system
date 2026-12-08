/*
 * Click nbfs://nbhost/SystemFileSystem/Templates/Licenses/license-default.txt to change this license
 * Click nbfs://nbhost/SystemFileSystem/Templates/Classes/Class.java to edit this template
 */
package cib.dev.clinic.management.system.domain.model;

/**
 *
 * @author digma
 */

import jakarta.persistence.AttributeConverter;
import jakarta.persistence.Converter;
import java.util.Base64;
import javax.crypto.Cipher;

import javax.crypto.spec.SecretKeySpec;

@Converter
public class CpfCryptoConverter implements AttributeConverter<String, String> {

    // Chave secreta com exatos 16 caracteres (128 bits) para encriptação AES
    private static final String CHAVE_SECRETA = "ClinicSaepKey123";
    private static final String ALGORITMO = "AES";

    @Override
    public String convertToDatabaseColumn(String cpfOriginal) {
        if (cpfOriginal == null || cpfOriginal.isBlank()) {
            return cpfOriginal;
        }
        try {
            SecretKeySpec key = new SecretKeySpec(CHAVE_SECRETA.getBytes(), ALGORITMO);
            Cipher cipher = Cipher.getInstance(ALGORITMO);
            cipher.init(Cipher.ENCRYPT_MODE, key);
            return Base64.getEncoder().encodeToString(cipher.doFinal(cpfOriginal.getBytes()));
        } catch (Exception e) {
            throw new RuntimeException("Erro ao encriptar o CPF", e);
        }
    }

    @Override
    public String convertToEntityAttribute(String cpfEncriptado) {
        if (cpfEncriptado == null || cpfEncriptado.isBlank()) {
            return cpfEncriptado;
        }
        try {
            SecretKeySpec key = new SecretKeySpec(CHAVE_SECRETA.getBytes(), ALGORITMO);
            Cipher cipher = Cipher.getInstance(ALGORITMO);
            cipher.init(Cipher.DECRYPT_MODE, key);
            return new String(cipher.doFinal(Base64.getDecoder().decode(cpfEncriptado)));
        } catch (Exception e) {
            // Caso exista algum dado antigo não encriptado na base de testes (ex: 'cpf_criptografado_001'), devolve como está
            return cpfEncriptado;
        }
    }
}
