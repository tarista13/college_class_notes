import React from 'react';
import { View, Text } from 'react-native';
import { globalStyles } from '../styles/global';

export default function AboutScreen() {
    return (
        <View style={globalStyles.container}>
            <Text style={globalStyles.about}>
                This application accesses information on monopoly players.
            </Text>
        </View>
    );
}
